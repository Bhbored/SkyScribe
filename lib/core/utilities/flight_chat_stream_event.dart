sealed class FlightChatStreamEvent {
  const FlightChatStreamEvent();
}

final class FlightChatTextDelta extends FlightChatStreamEvent {
  const FlightChatTextDelta(this.delta);

  final String delta;
}

final class FlightChatTurnComplete extends FlightChatStreamEvent {
  const FlightChatTurnComplete();
}

final class FlightChatError extends FlightChatStreamEvent {
  const FlightChatError(this.message);

  final String message;
}
