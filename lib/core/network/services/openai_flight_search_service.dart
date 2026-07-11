import 'dart:convert';
import 'dart:math';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:logger/logger.dart';
import 'package:openai_dart/openai_dart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:skyscribe/core/network/dtos/request/flight_request.dart';
import 'package:skyscribe/core/network/dtos/response/gpt/gpt_flight_search_response.dart';
import 'package:skyscribe/domain/entities/entities.dart';
import 'package:skyscribe/domain/extensions/gpt_flight_mapper.dart';

part 'openai_flight_search_service.g.dart';

Duration? retry(int _, Object _) => null;

const _defaultModel = 'gpt-4o-mini';

/// Minimal strict schema — fewer output fields means fewer billed tokens.
const _flightSearchSchema = <String, dynamic>{
  'type': 'object',
  'properties': {
    'flights': {
      'type': 'array',
      'items': {
        'type': 'object',
        'properties': {
          'airline': {'type': 'string'},
          'flight_number': {'type': 'string'},
          'from_code': {'type': 'string'},
          'to_code': {'type': 'string'},
          'departure_at': {'type': 'string'},
          'arrival_at': {'type': 'string'},
          'price': {'type': 'number'},
          'currency': {'type': 'string'},
          'stops': {'type': 'integer'},
        },
        'required': [
          'airline',
          'flight_number',
          'from_code',
          'to_code',
          'departure_at',
          'arrival_at',
          'price',
          'currency',
          'stops',
        ],
        'additionalProperties': false,
      },
    },
  },
  'required': ['flights'],
  'additionalProperties': false,
};

const _instructions =
    'Return commercial flights matching the query as JSON. '
    'Use web search when needed. Estimate fares in USD if unknown.';

final _logger = Logger(
  printer: PrettyPrinter(methodCount: 0, noBoxingByDefault: true),
);

@Riverpod(keepAlive: true, retry: retry)
OpenAiFlightSearchService openAiFlightSearchService(Ref ref) {
  return OpenAiFlightSearchService();
}

class OpenAiFlightSearchService {
  OpenAIClient? _client;
  String? _lastResponseId;

  OpenAIClient get client {
    _client ??= _createClient();
    return _client!;
  }

  OpenAIClient _createClient() {
    final apiKey = dotenv.env['OPENAI_API_KEY'];
    if (apiKey == null || apiKey.isEmpty) {
      throw Exception(
        'OPENAI_API_KEY is missing. Add it to your .env file.',
      );
    }

    return OpenAIClient(
      config: OpenAIConfig(
        authProvider: ApiKeyProvider(apiKey),
        timeout: const Duration(seconds: 120),
      ),
    );
  }

  Future<PaginatedFlights> search(FlightSearchRequest request) async {
    if (!request.hasCriteria) {
      throw Exception('Add at least one search filter before searching.');
    }

    _lastResponseId = null;
    _logger.i('OpenAI flight search started');
    return _fetchFlights(request, useWebSearch: true);
  }

  Future<PaginatedFlights> searchMore(
    FlightSearchRequest request,
    PaginatedFlights current,
  ) async {
    if (!current.hasMore) return current;

    final exclude = current.items.map((f) => f.flightNumber).toList();
    final nextPage = await _fetchFlights(
      request,
      excludeFlightNumbers: exclude,
      useWebSearch: false,
      previousResponseId: _lastResponseId,
    );

    return PaginatedFlights(
      items: [...current.items, ...nextPage.items],
      limit: request.limit,
      offset: current.offset,
      count: current.items.length + nextPage.items.length,
      total: current.items.length + nextPage.items.length,
      hasMoreResults: nextPage.hasMoreResults,
      notes: nextPage.notes ?? current.notes,
    );
  }

  int _maxOutputTokens(FlightSearchRequest request) {
    final configured = int.tryParse(
      dotenv.env['OPENAI_MAX_OUTPUT_TOKENS'] ?? '',
    );
    if (configured != null && configured > 0) return configured;

    return min(1800, 80 + request.limit * 110);
  }

  Future<PaginatedFlights> _fetchFlights(
    FlightSearchRequest request, {
    List<String> excludeFlightNumbers = const [],
    String? previousResponseId,
    required bool useWebSearch,
  }) async {
    final model = dotenv.env['OPENAI_MODEL'] ?? _defaultModel;
    final prompt = useWebSearch
        ? request.toSearchPrompt(excludeFlightNumbers: excludeFlightNumbers)
        : _followUpPrompt(request, excludeFlightNumbers);

    _logger.d('Prompt: $prompt (webSearch: $useWebSearch)');

    try {
      final response = await client.responses.create(
        CreateResponseRequest(
          model: model,
          instructions: _instructions,
          input: ResponseInput.text(prompt),
          previousResponseId: previousResponseId,
          tools: useWebSearch
              ? [ResponseTool.webSearch(searchContextSize: 'low')]
              : null,
          toolChoice: useWebSearch ? ResponseToolChoice.required : null,
          store: false,
          text: TextConfig(
            format: JsonSchemaFormat(
              name: 'flight_search_results',
              description: 'Flight options with fares',
              strict: true,
              schema: _flightSearchSchema,
            ),
          ),
          temperature: 0.1,
          maxOutputTokens: _maxOutputTokens(request),
        ),
      );

      _lastResponseId = response.id;
      _logUsage(response.usage);

      final parsed = _parseResponse(response.outputText);
      final flights = parsed.toFlightEntities();

      _logger.i('OpenAI flight search done → ${flights.length} flights');

      return PaginatedFlights(
        items: flights,
        limit: request.limit,
        offset: 0,
        count: flights.length,
        total: flights.length,
        hasMoreResults: flights.length >= request.limit,
        notes: parsed.notes,
      );
    } on OpenAIException catch (error, stackTrace) {
      _logger.e('OpenAI API error', error: error, stackTrace: stackTrace);
      throw Exception(error.message);
    } catch (error, stackTrace) {
      _logger.e('OpenAI flight search failed', error: error, stackTrace: stackTrace);
      rethrow;
    }
  }

  String _followUpPrompt(
    FlightSearchRequest request,
    List<String> excludeFlightNumbers,
  ) {
    final buffer = StringBuffer(
      'Return ${request.limit} more distinct flight options for the same search. ',
    );
    if (excludeFlightNumbers.isNotEmpty) {
      buffer.write('Exclude: ${excludeFlightNumbers.join(', ')}. ');
    }
    buffer.write('Do not repeat prior results.');
    return buffer.toString();
  }

  void _logUsage(ResponseUsage? usage) {
    if (usage == null) return;
    _logger.i(
      'Token usage → input: ${usage.inputTokens}, '
      'output: ${usage.outputTokens}, '
      'total: ${usage.totalTokens}',
    );
  }

  GptFlightSearchResponse _parseResponse(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      throw Exception('OpenAI returned an empty response.');
    }

    try {
      final decoded = jsonDecode(trimmed);
      if (decoded is! Map<String, dynamic>) {
        throw const FormatException('Expected a JSON object.');
      }
      return GptFlightSearchResponse.fromJson(decoded);
    } catch (error) {
      throw Exception('Could not parse flight results from OpenAI: $error');
    }
  }

  void dispose() {
    _client?.close();
    _client = null;
    _lastResponseId = null;
  }
}
