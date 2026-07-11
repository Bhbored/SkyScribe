import 'package:flutter/material.dart';
import 'package:skyscribe/core/constant/app_sizes.dart';
import 'package:skyscribe/domain/entities/chat_message.dart';

class ChatMessageBubble extends StatelessWidget {
  const ChatMessageBubble({super.key, required this.message});

  final ChatMessage message;

  bool get _isUser => message.role == ChatMessageRole.user;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final bubbleColor = _isUser
        ? colorScheme.primaryContainer.withValues(alpha: 0.45)
        : colorScheme.surface;
    final alignment =
        _isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start;
    final radius = BorderRadius.only(
      topLeft: Radius.circular(context.radiusLg),
      topRight: Radius.circular(context.radiusLg),
      bottomLeft: Radius.circular(_isUser ? context.radiusLg : context.radiusSm),
      bottomRight:
          Radius.circular(_isUser ? context.radiusSm : context.radiusLg),
    );

    return Column(
      crossAxisAlignment: alignment,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: bubbleColor,
            borderRadius: radius,
            border: _isUser
                ? null
                : Border.all(
                    color: colorScheme.outlineVariant.withValues(alpha: 0.45),
                  ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: context.spacingMd,
              vertical: context.spacingSm,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: context.screenWidth * 0.78,
              ),
              child: _MessageBody(
                content: message.content,
                isStreaming: message.isStreaming,
                isUser: _isUser,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _MessageBody extends StatelessWidget {
  const _MessageBody({
    required this.content,
    required this.isStreaming,
    required this.isUser,
  });

  final String content;
  final bool isStreaming;
  final bool isUser;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final displayText = content.isEmpty && isStreaming ? '...' : content;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SelectableText.rich(
          TextSpan(
            children: _parseMarkdownSpans(
              displayText,
              theme.textTheme.bodyMedium,
              colorScheme,
              isUser,
            ),
          ),
        ),
        if (isStreaming) ...[
          SizedBox(height: context.spacingXs),
          SizedBox(
            width: 14,
            height: 14,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: colorScheme.primary,
            ),
          ),
        ],
      ],
    );
  }

  List<InlineSpan> _parseMarkdownSpans(
    String text,
    TextStyle? baseStyle,
    ColorScheme colorScheme,
    bool isUser,
  ) {
    if (text.isEmpty) {
      return [TextSpan(text: '', style: baseStyle)];
    }

    final spans = <InlineSpan>[];
    final pattern = RegExp(r'\*\*(.+?)\*\*');
    var start = 0;

    for (final match in pattern.allMatches(text)) {
      if (match.start > start) {
        spans.add(
          TextSpan(
            text: text.substring(start, match.start),
            style: baseStyle,
          ),
        );
      }
      spans.add(
        TextSpan(
          text: match.group(1),
          style: baseStyle?.copyWith(fontWeight: FontWeight.w700),
        ),
      );
      start = match.end;
    }

    if (start < text.length) {
      spans.add(TextSpan(text: text.substring(start), style: baseStyle));
    }

    return spans;
  }
}
