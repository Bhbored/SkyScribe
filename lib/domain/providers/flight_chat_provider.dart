import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:skyscribe/core/network/dtos/request/flight_request.dart';
import 'package:skyscribe/core/network/services/openai_flight_chat_service.dart';
import 'package:skyscribe/core/network/services/openai_flight_search_service.dart';
import 'package:skyscribe/domain/entities/entities.dart';
import 'package:skyscribe/domain/providers/bookmarks_provider.dart';
import 'package:skyscribe/core/utilities/flight_chat_handlers.dart';
import 'package:skyscribe/core/utilities/flight_chat_state.dart';
import 'package:skyscribe/core/utilities/flight_chat_stream_event.dart';
import 'package:uuid/uuid.dart';

part 'flight_chat_provider.g.dart';

const _uuid = Uuid();

Duration? retry(int _, Object _) => null;

const _welcomeMessage = '''Hi! I'm **Skyscribe**, your flight assistant.

I can help you:
• **Search flights** — e.g. "Brussels to Beirut on 2026-10-11"
• **Filter** by airline or price range
• **Save flights** — say "bookmark ME123" after a search

I need **departure**, **destination**, and **travel date** before searching. The rest is optional.

Where would you like to go?''';

@Riverpod(keepAlive: true, retry: retry)
class FlightChat extends _$FlightChat {
  StreamSubscription<FlightChatStreamEvent>? _subscription;

  @override
  FlightChatState build() {
    ref.onDispose(() {
      unawaited(_subscription?.cancel());
    });

    return FlightChatState(
      messages: [
        ChatMessage(
          id: _uuid.v4(),
          role: ChatMessageRole.assistant,
          content: _welcomeMessage,
          createdAt: DateTime.now(),
        ),
      ],
    );
  }

  Future<void> sendMessage(String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty || state.isBusy) return;

    final userMessage = ChatMessage(
      id: _uuid.v4(),
      role: ChatMessageRole.user,
      content: trimmed,
      createdAt: DateTime.now(),
    );

    final assistantId = _uuid.v4();
    final assistantPlaceholder = ChatMessage(
      id: assistantId,
      role: ChatMessageRole.assistant,
      content: '',
      createdAt: DateTime.now(),
      isStreaming: true,
    );

    state = state.copyWith(
      isBusy: true,
      messages: [...state.messages, userMessage, assistantPlaceholder],
    );

    final chatService = ref.read(openAiFlightChatServiceProvider);
    final searchService = ref.read(openAiFlightSearchServiceProvider);

    final handlers = _FlightChatHandlers(
      searchFlights: searchService.search,
      bookmarkFlight: _bookmarkFlight,
    );

    await _subscription?.cancel();
    _subscription = chatService
        .sendMessage(
          text: trimmed,
          handlers: handlers,
        )
        .listen(
          (event) => _handleStreamEvent(event, assistantId, chatService),
          onError: (Object error) {
            _replaceAssistantMessage(
              assistantId,
              'Something went wrong. Please try again.',
              isStreaming: false,
            );
            state = state.copyWith(isBusy: false);
          },
          onDone: () {
            if (state.isBusy) {
              state = state.copyWith(isBusy: false);
            }
          },
        );
  }

  void _handleStreamEvent(
    FlightChatStreamEvent event,
    String assistantId,
    OpenAiFlightChatService chatService,
  ) {
    switch (event) {
      case FlightChatTextDelta(:final delta):
        _appendAssistantDelta(assistantId, delta);
      case FlightChatTurnComplete():
        _finalizeAssistantMessage(assistantId);
        state = state.copyWith(
          isBusy: false,
          draftRequest: chatService.draftRequest,
        );
      case FlightChatError(:final message):
        _replaceAssistantMessage(
          assistantId,
          message,
          isStreaming: false,
        );
        state = state.copyWith(isBusy: false);
    }
  }

  void _appendAssistantDelta(String assistantId, String delta) {
    state = state.copyWith(
      messages: [
        for (final message in state.messages)
          if (message.id == assistantId)
            message.copyWith(content: message.content + delta)
          else
            message,
      ],
    );
  }

  void _finalizeAssistantMessage(String assistantId) {
    state = state.copyWith(
      messages: [
        for (final message in state.messages)
          if (message.id == assistantId)
            message.copyWith(isStreaming: false)
          else
            message,
      ],
    );
  }

  void _replaceAssistantMessage(
    String assistantId,
    String content, {
    required bool isStreaming,
  }) {
    state = state.copyWith(
      messages: [
        for (final message in state.messages)
          if (message.id == assistantId)
            message.copyWith(content: content, isStreaming: isStreaming)
          else
            message,
      ],
    );
  }

  Future<String> _bookmarkFlight(String flightNumber) async {
    await ref.read(bookmarksProvider.future);

    final chatService = ref.read(openAiFlightChatServiceProvider);
    final flight = _findFlight(flightNumber, chatService.lastResults);

    if (flight == null) {
      return 'Could not find $flightNumber in the latest search results.';
    }

    final bookmarks = ref.read(bookmarksProvider).value ?? [];
    if (bookmarks.any((bookmark) => bookmark.flightId == flight.id)) {
      return '${flight.flightNumber} is already saved.';
    }

    ref.read(bookmarksProvider.notifier).add(flight);
    return 'Saved ${flight.airline} ${flight.flightNumber} (${flight.fromCode} → ${flight.toCode}).';
  }

  Flight? _findFlight(String flightNumber, List<Flight> results) {
    final normalized = flightNumber.toUpperCase().replaceAll(RegExp(r'\s+'), '');
    for (final flight in results) {
      final candidate =
          flight.flightNumber.toUpperCase().replaceAll(RegExp(r'\s+'), '');
      if (candidate == normalized || candidate.contains(normalized)) {
        return flight;
      }
    }
    return null;
  }

  void clearChat() {
    unawaited(_subscription?.cancel());
    ref.read(openAiFlightChatServiceProvider).resetConversation();
    state = FlightChatState(
      messages: [
        ChatMessage(
          id: _uuid.v4(),
          role: ChatMessageRole.assistant,
          content: _welcomeMessage,
          createdAt: DateTime.now(),
        ),
      ],
    );
  }
}

class _FlightChatHandlers implements FlightChatHandlers {
  const _FlightChatHandlers({
    required Future<PaginatedFlights> Function(FlightSearchRequest request)
        searchFlights,
    required Future<String> Function(String flightNumber) bookmarkFlight,
  })  : _searchFlights = searchFlights,
        _bookmarkFlight = bookmarkFlight;

  final Future<PaginatedFlights> Function(FlightSearchRequest request)
      _searchFlights;
  final Future<String> Function(String flightNumber) _bookmarkFlight;

  @override
  Future<PaginatedFlights> searchFlights(FlightSearchRequest request) =>
      _searchFlights(request);

  @override
  Future<String> bookmarkFlight(String flightNumber) =>
      _bookmarkFlight(flightNumber);
}
