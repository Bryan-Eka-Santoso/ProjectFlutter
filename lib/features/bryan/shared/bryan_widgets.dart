import 'dart:convert';
import 'package:flutter/material.dart';
import '../../../data/dummy_data.dart' show DonationCampaign;
import '../../../l10n/app_language.dart';
import '../../../models/chat_models.dart';
import '../../../models/orphanage.dart';
import '../../../services/chat_service.dart';
import '../../../services/firestore_photo_service.dart' show maxFirestorePhotoChars;
import '../../../theme/app_theme.dart';

/// Cek apakah error berasal dari Firestore rules yang belum di-deploy.
bool isPermissionDenied(Object error) {
  final msg = error.toString().toLowerCase();
  return msg.contains('permission-denied') || msg.contains('permission_denied');
}

/// Banner ramah saat koleksi baru Bryan belum dibuka di `firestore.rules`.
class RulesPendingBanner extends StatelessWidget {
  final String collectionLabel;

  const RulesPendingBanner({super.key, required this.collectionLabel});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppTheme.warning.withValues(alpha: 0.12),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.shield_outlined, color: AppTheme.warning),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                context.tr(
                  'Akses Firestore untuk "$collectionLabel" menunggu review & deploy patch rules oleh Vincent (lihat docs/bryan/firestore_rules_proposal.txt).',
                  'Firestore access for "$collectionLabel" is awaiting Vincent\'s rules review & deploy (see docs/bryan/firestore_rules_proposal.txt).',
                ),
                style: TextStyle(
                  fontSize: 12,
                  color: context.colors.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Placeholder skeleton sederhana tanpa dependency eksternal.
class SkeletonBox extends StatelessWidget {
  final double height;
  final double width;
  final double radius;

  const SkeletonBox({
    super.key,
    required this.height,
    this.width = double.infinity,
    this.radius = 12,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: context.colors.border.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}

/// Fullscreen viewer untuk gambar Base64 di chat/komunitas.
void showFullscreenBase64Image(BuildContext context, String photoBase64) {
  if (photoBase64.isEmpty || photoBase64.length > maxFirestorePhotoChars) return;
  try {
    final bytes = base64Decode(photoBase64);
    showDialog<void>(
      context: context,
      barrierColor: Colors.black87,
      builder: (ctx) => Dialog.fullscreen(
        backgroundColor: Colors.black,
        child: Stack(
          children: [
            Center(
              child: InteractiveViewer(
                maxScale: 5,
                child: Image.memory(bytes, fit: BoxFit.contain),
              ),
            ),
            SafeArea(
              child: Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  onPressed: () => Navigator.pop(ctx),
                  icon: const Icon(Icons.close_rounded, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  } on FormatException {
    // Abaikan data tidak valid.
  }
}

/// Reusable button milik Bryan yang dapat dipasang Gilbert di OrphanageProfileScreen
/// tanpa memodifikasi implementasi Gilbert secara langsung.
class ChatWithOrphanageButton extends StatefulWidget {
  final String ownerUid;
  final String orphanageName;
  final String? label;
  final bool compact;

  const ChatWithOrphanageButton({
    super.key,
    required this.ownerUid,
    required this.orphanageName,
    this.label,
    this.compact = false,
  });

  @override
  State<ChatWithOrphanageButton> createState() =>
      _ChatWithOrphanageButtonState();
}

class _ChatWithOrphanageButtonState extends State<ChatWithOrphanageButton> {
  bool _loading = false;

  Future<void> _openChat() async {
    if (_loading) return;
    if (widget.ownerUid.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            context.tr(
              'Pengelola panti belum dapat dihubungi.',
              'Orphanage manager cannot be contacted yet.',
            ),
          ),
        ),
      );
      return;
    }
    setState(() => _loading = true);
    try {
      final room = await ChatService().getOrCreateDirectChat(
        otherUid: widget.ownerUid,
        otherName: widget.orphanageName,
      );
      if (!mounted) return;
      await Navigator.pushNamed(context, '/chat-detail', arguments: room);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            context.tr('Gagal membuka chat: $e', 'Failed to open chat: $e'),
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = widget.label ?? context.tr('Kirim Pesan', 'Send Message');
    if (widget.compact) {
      return IconButton(
        tooltip: text,
        onPressed: _loading ? null : _openChat,
        icon: _loading
            ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Icon(Icons.chat_bubble_outline_rounded),
      );
    }
    return OutlinedButton.icon(
      onPressed: _loading ? null : _openChat,
      icon: _loading
          ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.chat_bubble_outline_rounded),
      label: Text(text),
    );
  }
}

/// Bottom sheet reusable untuk membagikan kampanye / panti / kebutuhan / achievement ke chat.
Future<void> showShareToChatSheet(
  BuildContext context, {
  required String shareType, // campaign | orphanage | need | achievement
  required String targetId,
  required String title,
  required String subtitle,
}) async {
  final chatService = ChatService();
  final uid = chatService.currentUid;
  if (uid == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          context.tr(
            'Silakan login untuk membagikan ke chat.',
            'Please sign in to share to chat.',
          ),
        ),
      ),
    );
    return;
  }

  final selectedRoom = await showModalBottomSheet<ChatRoom>(
    context: context,
    isScrollControlled: true,
    builder: (ctx) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.55,
      maxChildSize: 0.85,
      builder: (sheetCtx, scrollController) => Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  context.tr('Bagikan ke Chat', 'Share to Chat'),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(sheetCtx),
                  icon: const Icon(Icons.close_rounded),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: StreamBuilder<List<ChatRoom>>(
              stream: chatService.watchAllMyChats(),
              builder: (_, snap) {
                if (snap.connectionState == ConnectionState.waiting &&
                    !snap.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final rooms = snap.data ?? const <ChatRoom>[];
                if (rooms.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        context.tr(
                          'Belum ada percakapan. Mulai chat atau gabung komunitas dulu.',
                          'No conversations yet. Start a chat or join a community first.',
                        ),
                        textAlign: TextAlign.center,
                        style: TextStyle(color: context.colors.textSecondary),
                      ),
                    ),
                  );
                }
                return ListView.builder(
                  controller: scrollController,
                  itemCount: rooms.length,
                  itemBuilder: (_, i) {
                    final r = rooms[i];
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: context.colors.softBlue,
                        child: Icon(
                          r.isCommunity
                              ? Icons.groups_rounded
                              : Icons.person_rounded,
                          color: AppTheme.deepBlue,
                        ),
                      ),
                      title: Text(
                        r.title.isEmpty ? 'Chat' : r.title,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(
                        r.isCommunity
                            ? context.tr('Komunitas', 'Community')
                            : context.tr('Chat Langsung', 'Direct Chat'),
                      ),
                      trailing: const Icon(Icons.send_rounded, size: 18),
                      onTap: () => Navigator.pop(sheetCtx, r),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    ),
  );

  if (selectedRoom == null || !context.mounted) return;
  try {
    await chatService.sendDonationShare(
      chatId: selectedRoom.id,
      shareType: shareType,
      targetId: targetId,
      title: title,
      subtitle: subtitle,
    );
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          context.tr(
            'Berhasil dibagikan ke ${selectedRoom.title}.',
            'Shared to ${selectedRoom.title}.',
          ),
        ),
      ),
    );
  } catch (e) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.tr('Gagal berbagi: $e', 'Share failed: $e'))),
    );
  }
}

/// Adapter untuk membuka DonationDetailScreen milik Matthew dari share card.
void openSharedTarget(
  BuildContext context, {
  required String shareType,
  required String targetId,
  required String title,
  required String subtitle,
}) {
  if (shareType == 'orphanage') {
    Navigator.pushNamed(context, '/orphanage-profile', arguments: targetId);
  } else if (shareType == 'community') {
    Navigator.pushNamed(context, '/community-detail', arguments: targetId);
  } else if (shareType == 'need') {
    Navigator.pushNamed(context, '/orphanage-need', arguments: targetId);
  } else if (shareType == 'campaign') {
    Navigator.pushNamed(
      context,
      '/donation-detail',
      arguments: DonationCampaign(
        id: targetId,
        title: title,
        organizer: subtitle,
        category: 'Kegiatan Sosial',
        collected: 0,
        target: 1,
        donorCount: 0,
        daysLeft: 0,
        description: '',
        coverIcon: Icons.volunteer_activism_rounded,
        coverColor: AppTheme.deepBlue,
      ),
    );
  } else if (shareType == 'report') {
    Navigator.pushNamed(context, '/fund-usage', arguments: targetId);
  }
}

/// Format rupiah helper reusing Gilbert's formatter.
String formatIdr(int amount) => rupiah(amount);
