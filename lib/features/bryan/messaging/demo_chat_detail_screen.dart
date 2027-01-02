import 'package:flutter/material.dart';
import '../../../l10n/app_language.dart';
import '../../../models/chat_models.dart';
import '../../../theme/app_theme.dart';
import 'bantu_kita_avatar.dart';
import 'demo_messaging_fixtures.dart';
import 'donation_share_card.dart';

/// Chat Detail lokal untuk Mode Demo (tidak menyentuh production Firestore).
class DemoChatDetailScreen extends StatefulWidget {
  final DemoConversation conversation;

  const DemoChatDetailScreen({super.key, required this.conversation});

  @override
  State<DemoChatDetailScreen> createState() => _DemoChatDetailScreenState();
}

class _DemoChatDetailScreenState extends State<DemoChatDetailScreen> {
  final _ctrl = DemoMessagingController.instance;
  final _inputCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();

  @override
  void initState() {
    super.initState();
    _ctrl.addListener(_onChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _ctrl.markRead(widget.conversation.id);
    });
  }

  void _onChanged() {
    if (!mounted) return;
    setState(() {});
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
  }

  void _scrollToBottom() {
    if (!_scrollCtrl.hasClients) return;
    _scrollCtrl.animateTo(
      _scrollCtrl.position.maxScrollExtent,
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    _ctrl.removeListener(_onChanged);
    _inputCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _send() {
    final text = _inputCtrl.text.trim();
    if (text.isEmpty) return;
    _ctrl.sendText(widget.conversation.id, text);
    _inputCtrl.clear();
  }

  Future<void> _showDemoShareSheet() async {
    final selected = await showModalBottomSheet<DemoDonationShare>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(14),
              child: Text(
                context.tr(
                  '[DEMO] Bagikan Kampanye Donasi',
                  '[DEMO] Share Donation Campaign',
                ),
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
            ...DemoMessagingFixtures.donationShares.map(
              (s) => ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    s.imageAsset,
                    width: 48,
                    height: 36,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) =>
                        const Icon(Icons.volunteer_activism_rounded),
                  ),
                ),
                title: Text(s.title, style: const TextStyle(fontSize: 13)),
                subtitle: Text(s.organizer, style: const TextStyle(fontSize: 11)),
                onTap: () => Navigator.pop(ctx, s),
              ),
            ),
          ],
        ),
      ),
    );
    if (selected != null) {
      _ctrl.sendShare(widget.conversation.id, selected);
    }
  }

  @override
  Widget build(BuildContext context) {
    final conv = widget.conversation;
    final isGroup = conv.type == 'community';

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Row(
          children: [
            BantuKitaAvatar(
              name: conv.title,
              assetPath: conv.avatarAsset,
              size: 38,
              isOnline: conv.isOnline,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    conv.title,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    conv.subtitle,
                    style: TextStyle(
                      fontSize: 11,
                      color: conv.isOnline
                          ? AppTheme.success
                          : context.colors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            color: AppTheme.warning.withValues(alpha: 0.14),
            child: Text(
              context.tr(
                'Mode DEMO aktif — pesan hanya tersimpan lokal & tidak masuk ke Firebase.',
                'DEMO mode active — messages stay local and are not saved to Firebase.',
              ),
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(
            child: ListView.builder(
              controller: _scrollCtrl,
              padding: const EdgeInsets.all(14),
              itemCount: conv.messages.length,
              itemBuilder: (_, i) {
                final msg = conv.messages[i];
                final prev = i > 0 ? conv.messages[i - 1] : null;
                final sameSenderAsPrev =
                    prev != null && prev.senderId == msg.senderId;
                final showGroupAvatar =
                    isGroup && !msg.isMe && !sameSenderAsPrev;

                return Padding(
                  padding: EdgeInsets.only(top: sameSenderAsPrev ? 3 : 10),
                  child: Row(
                    mainAxisAlignment: msg.isMe
                        ? MainAxisAlignment.end
                        : MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      if (isGroup && !msg.isMe)
                        Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: showGroupAvatar
                              ? BantuKitaAvatar(
                                  name: msg.senderName,
                                  assetPath: msg.senderAvatarAsset,
                                  size: 30,
                                )
                              : const SizedBox(width: 30),
                        ),
                      Flexible(
                        child: Column(
                          crossAxisAlignment: msg.isMe
                              ? CrossAxisAlignment.end
                              : CrossAxisAlignment.start,
                          children: [
                            if (showGroupAvatar)
                              Padding(
                                padding: const EdgeInsets.only(
                                  left: 4,
                                  bottom: 3,
                                ),
                                child: Text(
                                  msg.senderName,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: AppTheme.deepBlue,
                                  ),
                                ),
                              ),
                            if (msg.messageType == 'donation_share' &&
                                msg.shareCard != null)
                              DonationShareCard(
                                shareType: msg.shareCard!.shareType,
                                targetId: msg.shareCard!.id,
                                title: msg.shareCard!.title,
                                subtitle: msg.shareCard!.organizer,
                                imageAsset: msg.shareCard!.imageAsset,
                                collected: msg.shareCard!.collected,
                                target: msg.shareCard!.target,
                                statusLabel: msg.shareCard!.statusLabel,
                                isDemo: true,
                              )
                            else
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 10,
                                ),
                                constraints: const BoxConstraints(
                                  maxWidth: 280,
                                ),
                                decoration: BoxDecoration(
                                  color: msg.messageType == 'announcement'
                                      ? AppTheme.warning.withValues(alpha: 0.14)
                                      : (msg.isMe
                                            ? AppTheme.deepBlue
                                            : context.colors.surface),
                                  borderRadius: BorderRadius.circular(14),
                                  border: msg.isMe &&
                                          msg.messageType != 'announcement'
                                      ? null
                                      : Border.all(
                                          color: msg.messageType == 'announcement'
                                              ? AppTheme.warning
                                              : context.colors.border,
                                        ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (msg.messageType == 'announcement')
                                      Padding(
                                        padding: const EdgeInsets.only(bottom: 4),
                                        child: Text(
                                          context.tr(
                                            'Pengumuman',
                                            'Announcement',
                                          ),
                                          style: const TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w800,
                                            color: AppTheme.warning,
                                          ),
                                        ),
                                      ),
                                    Text(
                                      msg.text,
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: msg.isMe &&
                                                msg.messageType != 'announcement'
                                            ? Colors.white
                                            : context.colors.textPrimary,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          formatChatTime(
                                            msg.createdAt,
                                            isEnglish: context.isEnglish,
                                          ),
                                          style: TextStyle(
                                            fontSize: 10,
                                            color: msg.isMe &&
                                                    msg.messageType !=
                                                        'announcement'
                                                ? Colors.white70
                                                : context.colors.textSecondary,
                                          ),
                                        ),
                                        if (msg.isMe) ...[
                                          const SizedBox(width: 4),
                                          const Icon(
                                            Icons.done_all_rounded,
                                            size: 13,
                                            color: Colors.white70,
                                          ),
                                        ],
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          SafeArea(
            child: Container(
              padding: const EdgeInsets.fromLTRB(8, 8, 12, 10),
              decoration: BoxDecoration(
                color: context.colors.surface,
                border: Border(top: BorderSide(color: context.colors.border)),
              ),
              child: Row(
                children: [
                  IconButton(
                    tooltip: context.tr(
                      'Bagikan Donasi',
                      'Share Donation',
                    ),
                    onPressed: _showDemoShareSheet,
                    icon: const Icon(
                      Icons.volunteer_activism_outlined,
                      color: AppTheme.deepBlue,
                    ),
                  ),
                  Expanded(
                    child: TextField(
                      controller: _inputCtrl,
                      minLines: 1,
                      maxLines: 4,
                      decoration: InputDecoration(
                        hintText: context.tr(
                          'Tulis pesan demo...',
                          'Write a demo message...',
                        ),
                      ),
                      onSubmitted: (_) => _send(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    onPressed: _send,
                    style: IconButton.styleFrom(
                      backgroundColor: AppTheme.deepBlue,
                    ),
                    icon: const Icon(Icons.send_rounded, color: Colors.white),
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
