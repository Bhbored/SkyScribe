import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:logger/logger.dart';
import 'package:openai_dart/openai_dart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:skyscribe/core/network/dtos/request/flight_request.dart';
import 'package:skyscribe/domain/entities/entities.dart';
import 'package:skyscribe/core/utilities/flight_chat_config.dart';
import 'package:skyscribe/core/utilities/flight_chat_handlers.dart';
import 'package:skyscribe/core/utilities/flight_chat_stream_event.dart';

part 'openai_flight_chat_service.g.dart';

Duration? retry(int _, Object _) => null;

final _logger = Logger(
  printer: PrettyPrinter(methodCount: 0, noBoxingByDefault: true),
);

@Riverpod(keepAlive: true, retry: retry)
OpenAiFlightChatService openAiFlightChatService(Ref ref) {
  return OpenAiFlightChatService();
}

class OpenAiFlightChatService {
  OpenAIClient? _client;
  String? _previousResponseId;
  FlightSearchRequest _draftRequest = const FlightSearchRequest();
  List<Flight> _lastResults = const [];

  OpenAIClient get client {
    _client ??= _createClient();
    return _client!;
  }

  FlightSearchRequest get draftRequest => _draftRequest;

  List<Flight> get lastResults => _lastResults;

  OpenAIClient _createClient() {
    final apiKey = dotenv.env['OPENAI_API_KEY'];
    if (apiKey == null || apiKey.isEmpty) {
      throw Exception('OPENAI_API_KEY is missing. Add it to your .env file.');
    }

    return OpenAIClient(
      config: OpenAIConfig(
        authProvider: ApiKeyProvider(apiKey),
        timeout: const Duration(seconds: 120),
      ),
    );
  }

  Stream<FlightChatStreamEvent> sendMessage({
    required String text,
    required FlightChatHandlers handlers,
  }) async* {
    try {
      var input = ResponseInput.text(text);
      var continueLoop = true;

      while (continueLoop) {
        final model = dotenv.env['OPENAI_MODEL'] ?? flightChatDefaultModel;
        final request = CreateResponseRequest(
          model: model,
          instructions: flightChatInstructions,
          input: input,
          previousResponseId: _previousResponseId,
          store: true,
          tools: [
            ResponseTool.function(
              name: 'set_search_params',
              description:
                  'Update the current flight search draft with extracted trip details.',
              parameters: flightChatSetSearchParamsSchema,
            ),
            ResponseTool.function(
              name: 'search_flights',
              description:
                  'Search flights using the current draft. Requires departure, arrival, and date.',
              parameters: flightChatSearchFlightsSchema,
            ),
            ResponseTool.function(
              name: 'bookmark_flight',
              description:
                  'Save a flight from the latest search results to bookmarks.',
              parameters: flightChatBookmarkFlightSchema,
              strict: true,
            ),
          ],
          toolChoice: ResponseToolChoice.auto,
          temperature: 0.3,
          maxOutputTokens: 1200,
        );

        final apiStream = client.responses.createStream(request);
        Response? completed;

        await for (final event in apiStream) {
          if (event is OutputTextDeltaEvent) {
            yield FlightChatTextDelta(event.delta);
          }
          if (event is ResponseCompletedEvent) {
            completed = event.response;
          }
        }

        final response = completed;
        if (response == null) {
          throw Exception('Chat response ended without completion.');
        }

        _previousResponseId = response.id;
        final functionCalls = response.functionCalls;

        if (functionCalls.isEmpty) {
          continueLoop = false;
          yield const FlightChatTurnComplete();
          continue;
        }

        final outputs = <FunctionCallOutputItem>[];
        for (final call in functionCalls) {
          final output = await _executeTool(call: call, handlers: handlers);
          outputs.add(
            FunctionCallOutputItem.string(callId: call.callId, output: output),
          );
        }

        input = ResponseInput.items(outputs);
      }
    } on OpenAIException catch (error, stackTrace) {
      _logger.e('OpenAI chat error', error: error, stackTrace: stackTrace);
      yield FlightChatError(error.message);
    } catch (error, stackTrace) {
      _logger.e('Flight chat failed', error: error, stackTrace: stackTrace);
      yield FlightChatError(error.toString());
    }
  }

  Future<String> _executeTool({
    required FunctionCallOutputItemResponse call,
    required FlightChatHandlers handlers,
  }) async {
    switch (call.name) {
      case 'set_search_params':
        return _handleSetSearchParams(call.argumentsMap);
      case 'search_flights':
        return _handleSearchFlights(handlers);
      case 'bookmark_flight':
        return _handleBookmarkFlight(call.argumentsMap, handlers: handlers);
      default:
        return jsonEncode({'error': 'Unknown tool: ${call.name}'});
    }
  }

  String _handleSetSearchParams(Map<String, dynamic> args) {
    final patch = FlightSearchRequest(
      depIata: _optionalString(args['dep_iata']),
      arrIata: _optionalString(args['arr_iata']),
      flightDate: _optionalString(args['flight_date']),
      airlineIata: _optionalString(args['airline_iata']),
      priceMin: _optionalDouble(args['price_min']),
      priceMax: _optionalDouble(args['price_max']),
      limit: _optionalInt(args['limit']) ?? _draftRequest.limit,
    );

    _draftRequest = _draftRequest.merge(patch);

    return jsonEncode({
      'status': 'ok',
      'draft': _draftRequestToJson(_draftRequest),
      'missing_required': _draftRequest.missingRequiredFields,
      'ready_to_search': _draftRequest.hasRequiredFields,
    });
  }

  Future<String> _handleSearchFlights(FlightChatHandlers handlers) async {
    if (!_draftRequest.hasRequiredFields) {
      return jsonEncode({
        'error': 'missing_required_fields',
        'missing': _draftRequest.missingRequiredFields,
      });
    }

    final results = await handlers.searchFlights(_draftRequest);
    _lastResults = results.items;

    return jsonEncode({
      'status': 'ok',
      'count': results.items.length,
      'flights': results.items
          .map(
            (flight) => {
              'flight_number': flight.flightNumber,
              'airline': flight.airline,
              'route': '${flight.fromCode} → ${flight.toCode}',
              'departure': flight.departureDate.toIso8601String(),
              'price': flight.price,
              'currency': flight.currency,
              'stops': flight.stops,
            },
          )
          .toList(),
      'notes': results.notes,
    });
  }

  Future<String> _handleBookmarkFlight(
    Map<String, dynamic> args, {
    required FlightChatHandlers handlers,
  }) async {
    final flightNumber = args['flight_number'] as String?;
    if (flightNumber == null || flightNumber.trim().isEmpty) {
      return jsonEncode({'error': 'flight_number is required'});
    }

    final message = await handlers.bookmarkFlight(flightNumber.trim());
    return jsonEncode({'status': 'ok', 'message': message});
  }

  Map<String, dynamic> _draftRequestToJson(FlightSearchRequest request) {
    return {
      if (request.depIata != null) 'dep_iata': request.depIata,
      if (request.arrIata != null) 'arr_iata': request.arrIata,
      if (request.flightDate != null) 'flight_date': request.flightDate,
      if (request.airlineIata != null) 'airline_iata': request.airlineIata,
      if (request.priceMin != null) 'price_min': request.priceMin,
      if (request.priceMax != null) 'price_max': request.priceMax,
      'limit': request.limit,
    };
  }

  String? _optionalString(Object? value) {
    if (value == null) return null;
    final text = value.toString().trim();
    return text.isEmpty ? null : text;
  }

  double? _optionalDouble(Object? value) {
    if (value == null) return null;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString());
  }

  int? _optionalInt(Object? value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value.toString());
  }

  void resetConversation() {
    _previousResponseId = null;
    _draftRequest = const FlightSearchRequest();
    _lastResults = const [];
  }

  void dispose() {
    _client?.close();
    _client = null;
    resetConversation();
  }
}
