import 'package:flutter/material.dart';
import '../../../data/dummy_data.dart' show DonationCampaign;
import '../../../l10n/app_language.dart';
import '../../../models/chat_models.dart';
import '../../../services/chat_service.dart';
import '../../../services/home_feed_service.dart';
import '../../../services/orphanage_service.dart';
import '../../../theme/app_theme.dart';
import '../demo/demo_repository.dart';
import '../demo/screens/demo_chat_screen.dart';
import '../messaging/bantu_kita_avatar.dart';

/// Resolver untuk menemukan tujuan chat penyelenggara campaign Matthew
/// tanpa mengasumsikan `organizerId` selalu berupa Firebase UID.
class OrganizerChatResolver {
  OrganizerChatResolver({
    HomeFeedService? feedService,
    OrphanageService? orphanageService,
    ChatService? chatService,
  }) : _feed = feedService ?? HomeFeedService(),
       _orphanages = orphanageService ?? OrphanageService(),
       _chats = chatService ?? ChatService();

  final HomeFeedService _feed;
  final OrphanageService _orphanages;
  final ChatService _chats;

  Future<({ChatRoom room, DonationCampaign campaign})> openForCampaign(
    String campaignId,
  ) async {
    final uid = _chats.currentUid;
    if (uid == null) throw StateError('Silakan login terlebih dahulu.');

    final info = await _feed.getCampaignWithOrganizer(campaignId);
    if (info == null) throw StateError('Campaign tidak ditemukan.');

    final rawOrgId = info.organizerId.trim();
    if (rawOrgId.isEmpty) {
      throw StateError('Penyelenggara campaign belum dapat dihubungi.');
    }

    // 1. Cek apakah organizerId adalah ID panti asuhan milik Gilbert.
    final orphanage = await _orphanages.getOrphanage(rawOrgId);
    final targetUid = (orphanage != null && orphanage.ownerUid.isNotEmpty)
        ? orphanage.ownerUid
        : rawOrgId;
    final targetName = (orphanage != null && orphanage.name.isNotEmpty)
        ? orphanage.name
        : info.organizerName;

    if (targetUid == uid) {
      throw StateError('Ini adalah campaign yang kamu kelola sendiri.');
    }

    // 2. Validasi penerima benar-benar ada di `orphanages` atau `profiles`.
    if (orphanage == null) {
      final profile = await _chats.getProfile(targetUid);
      if (profile == null) {
        throw StateError('Penyelenggara campaign belum dapat dihubungi.');
      }
    }

    // 3. Get-or-create direct chat deterministik (tidak membuat duplikat).
    final room = await _chats.getOrCreateDirectChat(
      otherUid: targetUid,
      otherName: targetName,
    );
    return (room: room, campaign: info.campaign);
  }
}

/// Reusable button untuk Matthew (`DonationDetailScreen`):
/// Membuka direct chat dengan penanggung jawab campaign lengkap dengan context card.
class ChatOrganizerButton extends StatefulWidget {
  final String campaignId;
  final String? label;

  const ChatOrganizerButton({
    super.key,
    required this.campaignId,
    this.label,
  });

  @override
  State<ChatOrganizerButton> createState() => _ChatOrganizerButtonState();
}

class _ChatOrganizerButtonState extends State<ChatOrganizerButton> {
  bool _loading = false;

  Future<void> _open() async {
    if (_loading) return;
    setState(() => _loading = true);
    try {
      final result = await OrganizerChatResolver().openForCampaign(
        widget.campaignId,
      );
      if (!mounted) return;
      await Navigator.pushNamed(
        context,
        '/chat-detail',
        arguments: (room: result.room, campaignContext: result.campaign),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$e')),
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: _loading ? null : _open,
      icon: _loading
          ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.chat_bubble_outline_rounded),
      label: Text(
        widget.label ?? context.tr('Chat Penyelenggara', 'Chat Organizer'),
      ),
    );
  }
}

/// Reusable button untuk Matthew (`DonationDetailScreen`):
/// Membuka Share Destination Bottom Sheet (gaya TikTok → WhatsApp).
class BantuKitaDonationShareButton extends StatelessWidget {
  final String campaignId;
  final String title;
  final String organizer;

  const BantuKitaDonationShareButton({
    super.key,
    required this.campaignId,
    required this.title,
    required this.organizer,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: context.tr('Bagikan Donasi', 'Share Donation'),
      icon: const Icon(Icons.share_rounded),
      onPressed: () => showShareDestinationSheet(
        context,
        targetType: 'campaign',
        targetId: campaignId,
        title: title,
        subtitle: organizer,
      ),
    );
  }
}

/// Share Destination Bottom Sheet gaya TikTok → WhatsApp:
/// - Judul "Bagikan Donasi" + preview singkat konten
/// - Search bar tujuan (Komunitasku, Chat Terbaru, Teman / Pengguna)
/// - Multi-select tujuan
/// - Caption opsional (keyboard-aware)
/// - Tombol "Kirim (N)" dengan indikator loading & konfirmasi backend
Future<void> showShareDestinationSheet(
  BuildContext context, {
  required String targetType,
  required String targetId,
  required String title,
  required String subtitle,
}) async {
  final demo = DemoRepository.instance;
  if (demo.demoMode) {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _DemoShareDestinationSheet(
        targetType: targetType,
        targetId: targetId,
        title: title,
        subtitle: subtitle,
      ),
    );
    return;
  }

  final chatService = ChatService();
  final uid = chatService.currentUid;
  if (uid == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          context.tr('Silakan login untuk membagikan.', 'Please sign in.'),
        ),
      ),
    );
    return;
  }

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _LiveShareDestinationSheet(
      chatService: chatService,
      targetType: targetType,
      targetId: targetId,
      title: title,
      subtitle: subtitle,
    ),
  );
}

class _SharePreviewHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const _SharePreviewHeader({
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: context.colors.softBlue.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: context.colors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              gradient: AppTheme.headerGradient,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.volunteer_activism_rounded,
              color: Colors.white,
              size: 22,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11,
                    color: context.colors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DemoShareDestinationSheet extends StatefulWidget {
  final String targetType;
  final String targetId;
  final String title;
  final String subtitle;

  const _DemoShareDestinationSheet({
    required this.targetType,
    required this.targetId,
    required this.title,
    required this.subtitle,
  });

  @override
  State<_DemoShareDestinationSheet> createState() =>
      _DemoShareDestinationSheetState();
}

class _DemoShareDestinationSheetState
    extends State<_DemoShareDestinationSheet> {
  final _repo = DemoRepository.instance;
  final _captionCtrl = TextEditingController();
  final _selectedIds = <String>{};
  String _query = '';
  bool _sending = false;

  @override
  void dispose() {
    _captionCtrl.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (_selectedIds.isEmpty || _sending) return;
    setState(() => _sending = true);
    final campId = _repo.campaignById(widget.targetId) != null
        ? widget.targetId
        : _repo.campaigns.first.id;
    final caption = _captionCtrl.text.trim();
    final ids = _selectedIds.toList();
    for (final id in ids) {
      await _repo.sendDonationShare(id, campId);
      if (caption.isNotEmpty) {
        await _repo.sendTextMessage(id, caption);
      }
    }
    if (!mounted) return;
    final nav = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    nav.pop();
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          ids.length == 1
              ? '[DEMO] Campaign berhasil dibagikan!'
              : '[DEMO] Campaign dibagikan ke ${ids.length} percakapan!',
        ),
        action: ids.length == 1
            ? SnackBarAction(
                label: 'Buka Chat',
                onPressed: () => nav.push(
                  MaterialPageRoute(
                    builder: (_) => DemoChatScreen(conversationId: ids.first),
                  ),
                ),
              )
            : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final q = _query.trim().toLowerCase();
    final active = _repo.activeConversations
        .where(
          (c) =>
              !(widget.targetType == 'community' &&
                  c.type == 'community' &&
                  (c.communityId == widget.targetId || c.id == widget.targetId)),
        )
        .where((c) => q.isEmpty || c.title.toLowerCase().contains(q))
        .toList();

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: MediaQuery.of(context).size.height * 0.72,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 8, 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      '[DEMO] Bagikan Donasi',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
              ),
              _SharePreviewHeader(
                title: widget.title,
                subtitle: widget.subtitle,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: TextField(
                  onChanged: (v) => setState(() => _query = v),
                  decoration: const InputDecoration(
                    hintText: 'Cari teman atau komunitas...',
                    prefixIcon: Icon(Icons.search_rounded),
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: active.length,
                  itemBuilder: (_, i) {
                    final c = active[i];
                    final checked = _selectedIds.contains(c.id);
                    return ListTile(
                      leading: BantuKitaAvatar(
                        name: c.title,
                        assetPath: c.avatarAsset,
                        size: 42,
                      ),
                      title: Text(
                        c.title,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(
                        c.type == 'community'
                            ? 'Komunitas'
                            : (c.type == 'organization'
                                  ? 'Panti / Yayasan'
                                  : 'Teman'),
                      ),
                      trailing: Checkbox(
                        value: checked,
                        activeColor: AppTheme.deepBlue,
                        onChanged: (_) => setState(() {
                          if (checked) {
                            _selectedIds.remove(c.id);
                          } else {
                            _selectedIds.add(c.id);
                          }
                        }),
                      ),
                      onTap: () => setState(() {
                        if (checked) {
                          _selectedIds.remove(c.id);
                        } else {
                          _selectedIds.add(c.id);
                        }
                      }),
                    );
                  },
                ),
              ),
              Container(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
                decoration: BoxDecoration(
                  color: context.colors.surface,
                  border: Border(top: BorderSide(color: context.colors.border)),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: _captionCtrl,
                      maxLines: 2,
                      minLines: 1,
                      decoration: const InputDecoration(
                        hintText: 'Tambahkan pesan (opsional)...',
                        prefixIcon: Icon(Icons.message_outlined, size: 18),
                      ),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton.icon(
                      onPressed:
                          (_selectedIds.isEmpty || _sending) ? null : _send,
                      icon: const Icon(Icons.send_rounded),
                      label: Text(
                        _selectedIds.isEmpty
                            ? 'Pilih Tujuan'
                            : 'Kirim (${_selectedIds.length})',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Tujuan terpilih (either an existing `ChatRoom` or a `PublicProfile` user).
class _ShareTarget {
  final String key;
  final ChatRoom? room;
  final PublicProfile? user;

  const _ShareTarget({required this.key, this.room, this.user});
}

class _LiveShareDestinationSheet extends StatefulWidget {
  final ChatService chatService;
  final String targetType;
  final String targetId;
  final String title;
  final String subtitle;

  const _LiveShareDestinationSheet({
    required this.chatService,
    required this.targetType,
    required this.targetId,
    required this.title,
    required this.subtitle,
  });

  @override
  State<_LiveShareDestinationSheet> createState() =>
      _LiveShareDestinationSheetState();
}

class _LiveShareDestinationSheetState
    extends State<_LiveShareDestinationSheet> {
  final _captionCtrl = TextEditingController();
  final _selected = <String, _ShareTarget>{};
  String _query = '';
  bool _sending = false;

  @override
  void dispose() {
    _captionCtrl.dispose();
    super.dispose();
  }

  void _toggle(_ShareTarget target) {
    setState(() {
      if (_selected.containsKey(target.key)) {
        _selected.remove(target.key);
      } else {
        _selected[target.key] = target;
      }
    });
  }

  Future<void> _send() async {
    if (_selected.isEmpty || _sending) return;
    setState(() => _sending = true);
    final caption = _captionCtrl.text.trim();
    final targets = _selected.values.toList();
    ChatRoom? firstSentRoom;

    try {
      for (final t in targets) {
        if (t.room != null) {
          await widget.chatService.sendDonationShare(
            chatId: t.room!.id,
            shareType: widget.targetType,
            targetId: widget.targetId,
            title: widget.title,
            subtitle: widget.subtitle,
            caption: caption,
          );
          firstSentRoom ??= t.room;
        } else if (t.user != null) {
          final room = await widget.chatService.sendDonationShareToUser(
            otherUid: t.user!.uid,
            otherName: t.user!.name,
            shareType: widget.targetType,
            targetId: widget.targetId,
            title: widget.title,
            subtitle: widget.subtitle,
            caption: caption,
          );
          firstSentRoom ??= room;
        }
      }
      if (!mounted) return;
      final nav = Navigator.of(context);
      final messenger = ScaffoldMessenger.of(context);
      nav.pop();
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            targets.length == 1
                ? context.tr(
                    'Campaign berhasil dibagikan ke ${firstSentRoom?.title ?? 'chat'}!',
                    'Shared to ${firstSentRoom?.title ?? 'chat'}!',
                  )
                : context.tr(
                    'Campaign berhasil dibagikan ke ${targets.length} tujuan!',
                    'Shared to ${targets.length} destinations!',
                  ),
          ),
          action: targets.length == 1 && firstSentRoom != null
              ? SnackBarAction(
                  label: context.tr('Buka Chat', 'Open Chat'),
                  onPressed: () => nav.pushNamed(
                    '/chat-detail',
                    arguments: firstSentRoom,
                  ),
                )
              : null,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            context.tr('Gagal membagikan: $e', 'Failed to share: $e'),
          ),
        ),
      );
      setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final uid = widget.chatService.currentUid ?? '';
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: MediaQuery.of(context).size.height * 0.78,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 8, 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      context.tr('Bagikan Donasi', 'Share Donation'),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
              ),
              _SharePreviewHeader(
                title: widget.title,
                subtitle: widget.subtitle,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: TextField(
                  onChanged: (v) => setState(() => _query = v),
                  decoration: InputDecoration(
                    hintText: context.tr(
                      'Cari teman atau komunitas...',
                      'Search friends or communities...',
                    ),
                    prefixIcon: const Icon(Icons.search_rounded),
                  ),
                ),
              ),
              Expanded(
                child: StreamBuilder<List<ChatRoom>>(
                  stream: widget.chatService.watchAllMyChats(),
                  builder: (_, roomSnap) {
                    return StreamBuilder<List<PublicProfile>>(
                      stream: widget.chatService.watchOtherProfiles(),
                      builder: (_, userSnap) {
                        if (roomSnap.connectionState ==
                                ConnectionState.waiting &&
                            !roomSnap.hasData) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                        final q = _query.trim().toLowerCase();
                        final myRooms = (roomSnap.data ?? const <ChatRoom>[])
                            .where((r) => r.isMember(uid))
                            .where(
                              (r) =>
                                  !(widget.targetType == 'community' &&
                                      r.isCommunity &&
                                      (r.communityId == widget.targetId ||
                                          r.id == widget.targetId)),
                            )
                            .where(
                              (r) =>
                                  q.isEmpty ||
                                  r.title.toLowerCase().contains(q),
                            )
                            .toList();
                        final communities =
                            myRooms.where((r) => r.isCommunity).toList();
                        final directs =
                            myRooms.where((r) => !r.isCommunity).toList();
                        final existingPeers = directs
                            .map((r) => r.otherMemberId(uid))
                            .whereType<String>()
                            .toSet();
                        final users =
                            (userSnap.data ?? const <PublicProfile>[])
                                .where(
                                  (u) =>
                                      !existingPeers.contains(u.uid) &&
                                      (q.isEmpty ||
                                          u.name.toLowerCase().contains(q)),
                                )
                                .toList();

                        if (communities.isEmpty &&
                            directs.isEmpty &&
                            users.isEmpty) {
                          return Center(
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: Text(
                                context.tr(
                                  'Tidak ada tujuan yang cocok.',
                                  'No matching destinations.',
                                ),
                                style: TextStyle(
                                  color: context.colors.textSecondary,
                                ),
                              ),
                            ),
                          );
                        }

                        return ListView(
                          children: [
                            if (communities.isNotEmpty) ...[
                              _sectionLabel(
                                context.tr('Komunitasku', 'My Communities'),
                              ),
                              ...communities.map((r) {
                                final key = 'room:${r.id}';
                                return ListTile(
                                  leading: BantuKitaAvatar(
                                    name: r.title,
                                    fallbackIcon: Icons.groups_rounded,
                                    size: 42,
                                  ),
                                  title: Text(
                                    r.title,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  subtitle: Text(
                                    '${r.members.length} ${context.tr('anggota', 'members')}',
                                  ),
                                  trailing: Checkbox(
                                    value: _selected.containsKey(key),
                                    activeColor: AppTheme.deepBlue,
                                    onChanged: (_) =>
                                        _toggle(_ShareTarget(key: key, room: r)),
                                  ),
                                  onTap: () =>
                                      _toggle(_ShareTarget(key: key, room: r)),
                                );
                              }),
                            ],
                            if (directs.isNotEmpty) ...[
                              _sectionLabel(
                                context.tr('Chat Terbaru', 'Recent Chats'),
                              ),
                              ...directs.map((r) {
                                final key = 'room:${r.id}';
                                return ListTile(
                                  leading: BantuKitaAvatar(
                                    name: r.title.isEmpty ? 'Chat' : r.title,
                                    size: 42,
                                  ),
                                  title: Text(
                                    r.title.isEmpty ? 'Chat' : r.title,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  trailing: Checkbox(
                                    value: _selected.containsKey(key),
                                    activeColor: AppTheme.deepBlue,
                                    onChanged: (_) =>
                                        _toggle(_ShareTarget(key: key, room: r)),
                                  ),
                                  onTap: () =>
                                      _toggle(_ShareTarget(key: key, room: r)),
                                );
                              }),
                            ],
                            if (users.isNotEmpty) ...[
                              _sectionLabel(
                                context.tr(
                                  'Teman & Pengguna',
                                  'Friends & Users',
                                ),
                              ),
                              ...users.map((u) {
                                final key = 'user:${u.uid}';
                                return ListTile(
                                  leading: BantuKitaAvatar(
                                    name: u.name,
                                    photoBase64: u.photoBase64,
                                    fallbackIcon: u.isOrphanage
                                        ? Icons.home_work_rounded
                                        : Icons.person_rounded,
                                    size: 42,
                                  ),
                                  title: Text(
                                    u.name,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  subtitle: Text(
                                    u.isOrphanage
                                        ? context.tr('Panti Asuhan', 'Orphanage')
                                        : context.tr('Pengguna', 'User'),
                                  ),
                                  trailing: Checkbox(
                                    value: _selected.containsKey(key),
                                    activeColor: AppTheme.deepBlue,
                                    onChanged: (_) =>
                                        _toggle(_ShareTarget(key: key, user: u)),
                                  ),
                                  onTap: () =>
                                      _toggle(_ShareTarget(key: key, user: u)),
                                );
                              }),
                            ],
                          ],
                        );
                      },
                    );
                  },
                ),
              ),
              Container(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
                decoration: BoxDecoration(
                  color: context.colors.surface,
                  border: Border(top: BorderSide(color: context.colors.border)),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: _captionCtrl,
                      maxLines: 2,
                      minLines: 1,
                      maxLength: 500,
                      decoration: InputDecoration(
                        counterText: '',
                        hintText: context.tr(
                          'Tambahkan pesan (opsional)...',
                          'Add a caption (optional)...',
                        ),
                        prefixIcon: const Icon(
                          Icons.message_outlined,
                          size: 18,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton.icon(
                      onPressed:
                          (_selected.isEmpty || _sending) ? null : _send,
                      icon: _sending
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : const Icon(Icons.send_rounded),
                      label: Text(
                        _selected.isEmpty
                            ? context.tr('Pilih Tujuan', 'Select Destination')
                            : context.tr(
                                'Kirim (${_selected.length})',
                                'Send (${_selected.length})',
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionLabel(String text) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
    child: Text(
      text,
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: context.colors.textSecondary,
      ),
    ),
  );
}
