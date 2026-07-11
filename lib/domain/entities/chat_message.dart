import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_message.freezed.dart';

enum ChatMessageRole { user, assistant }

@freezed
sealed class ChatMessage with _$ChatMessage {
  const factory ChatMessage({
    required String id,
    required ChatMessageRole role,
    required String content,
    required DateTime createdAt,
    @Default(false) bool isStreaming,
  }) = _ChatMessage;
}
