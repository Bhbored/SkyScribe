import 'package:skyscribe/core/network/dtos/request/flight_request.dart';
import 'package:skyscribe/domain/entities/chat_message.dart';

class FlightChatState {
  const FlightChatState({
    required this.messages,
    this.isBusy = false,
    this.draftRequest,
  });

  final List<ChatMessage> messages;
  final bool isBusy;
  final FlightSearchRequest? draftRequest;

  FlightChatState copyWith({
    List<ChatMessage>? messages,
    bool? isBusy,
    FlightSearchRequest? draftRequest,
  }) {
    return FlightChatState(
      messages: messages ?? this.messages,
      isBusy: isBusy ?? this.isBusy,
      draftRequest: draftRequest ?? this.draftRequest,
    );
  }
}
