import 'package:material_ui/material_ui.dart';

import '../../core/state/app_state.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../../core/utils/ui_helpers.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/mk_card.dart';
import '../../core/widgets/mk_image.dart';

/// Inbox of conversations started from product pages.
class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final conversations = AppScope.of(context).conversations;

    return Scaffold(
      appBar: AppBar(title: const Text('Ujumbe')),
      body: conversations.isEmpty
          ? const Center(
              child: EmptyState(
                icon: Icons.forum_outlined,
                title: 'Hakuna ujumbe bado',
                message:
                    'Fungua bidhaa sokoni kisha bonyeza "Wasiliana na mfuzaji".',
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(AppSpacing.page),
              itemCount: conversations.length,
              separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
              itemBuilder: (context, index) {
                final chat = conversations[index];
                return MkCard(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  onTap: () =>
                      pushScreen(context, ChatScreen(conversationId: chat.id)),
                  child: Row(
                    children: [
                      FarmerAvatar(initials: initialsOf(chat.sellerName)),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(chat.sellerName, style: AppText.bodyStrong),
                            Text(chat.productName, style: AppText.label),
                            Text(
                              chat.messages.last.text,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppText.small,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key, required this.conversationId});

  final String conversationId;

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _input = TextEditingController();

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  void _send() {
    final text = _input.text.trim();
    if (text.isEmpty) return;
    AppScope.read(context).replyTo(widget.conversationId, text);
    _input.clear();
  }

  @override
  Widget build(BuildContext context) {
    final matches = AppScope.of(context)
        .conversations
        .where((c) => c.id == widget.conversationId);
    if (matches.isEmpty) {
      return Scaffold(appBar: AppBar(title: const Text('Ujumbe')));
    }
    final chat = matches.first;
    final messages = chat.messages.reversed.toList();

    return Scaffold(
      appBar: AppBar(title: Text(chat.sellerName)),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: AppColors.surfaceAlt,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.page,
              vertical: AppSpacing.sm,
            ),
            child: Text(
              'Kuhusu: ${chat.productName} · Simu ${chat.sellerPhone}. '
              'Ujumbe umehifadhiwa kwenye simu hii; kwa jibu la haraka, piga simu.',
              style: AppText.small,
            ),
          ),
          Expanded(
            child: ListView.builder(
              reverse: true,
              padding: const EdgeInsets.all(AppSpacing.page),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final message = messages[index];
                return Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 300),
                    margin: const EdgeInsets.only(top: AppSpacing.sm),
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: AppColors.primarySoft,
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(message.text, style: AppText.body),
                        Text(message.time, style: AppText.overline),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _input,
                      minLines: 1,
                      maxLines: 4,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: const InputDecoration(
                        hintText: 'Andika ujumbe',
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  IconButton.filled(
                    tooltip: 'Tuma',
                    onPressed: _send,
                    icon: const Icon(Icons.send_rounded),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
