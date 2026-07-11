import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:skyscribe/core/constant/app_sizes.dart';
import 'package:skyscribe/domain/entities/chat_message.dart';
import 'package:skyscribe/domain/providers/flight_chat_provider.dart';
import 'package:skyscribe/features/screens/dashboard/widgets/chat/chat_input_bar.dart';
import 'package:skyscribe/features/screens/dashboard/widgets/chat/chat_message_bubble.dart';

class FlightChatScreen extends ConsumerStatefulWidget {
  const FlightChatScreen({super.key});

  @override
  ConsumerState<FlightChatScreen> createState() => _FlightChatScreenState();
}

class _FlightChatScreenState extends ConsumerState<FlightChatScreen> {
  final _inputController = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _inputController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
      );
    });
  }

  void _sendMessage() {
    final text = _inputController.text;
    if (text.trim().isEmpty) return;
    _inputController.clear();
    ref.read(flightChatProvider.notifier).sendMessage(text);
    _scrollToBottom();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final chatState = ref.watch(flightChatProvider);

    ref.listen(flightChatProvider, (_, _) => _scrollToBottom());

    return Scaffold(
      backgroundColor: colorScheme.surfaceContainerLow,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Skyscribe Chat',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              'AI flight assistant',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: chatState.isBusy
                ? null
                : () => ref.read(flightChatProvider.notifier).clearChat(),
            icon: const Icon(LucideIcons.rotateCcw, size: 20),
            tooltip: 'New chat',
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.separated(
              controller: _scrollController,
              padding: EdgeInsets.fromLTRB(
                context.containerMargin,
                context.spacingMd,
                context.containerMargin,
                context.spacingMd,
              ),
              itemCount: chatState.messages.length,
              separatorBuilder: (_, _) => SizedBox(height: context.spacingMd),
              itemBuilder: (context, index) {
                final message = chatState.messages[index];
                final isUser = message.role == ChatMessageRole.user;
                return Align(
                  alignment:
                      isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: ChatMessageBubble(message: message),
                );
              },
            ),
          ),
          ChatInputBar(
            controller: _inputController,
            onSend: _sendMessage,
            isBusy: chatState.isBusy,
          ),
        ],
      ),
    );
  }
}
