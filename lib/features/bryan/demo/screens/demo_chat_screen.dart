import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../l10n/app_language.dart';
import '../../../../models/chat_models.dart';
import '../../../../models/orphanage.dart' show rupiah;
import '../../../../theme/app_theme.dart';
import '../../messaging/bantu_kita_avatar.dart';
import '../../messaging/donation_share_card.dart';
import '../demo_models.dart';
import '../demo_repository.dart';
import 'demo_communities_view.dart';

/// Layar Chat Detail interaktif untuk DemoRepository (persisten lokal, bukan Firestore).
class DemoChatScreen extends StatefulWidget {
  final String conversationId;

  const DemoChatScreen({super.key, required this.conversationId});

  @override
  State<DemoChatScreen> createState() => _DemoChatScreenState();
}

class _DemoChatScreenState extends State<DemoChatScreen> {
  final _repo = DemoRepository.instance;
  final _inputCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();
  String? _replyToText;

  @override
  void initState() {
    super.initState();
    _repo.addListener(_onChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _repo.markConversationRead(widget.conversationId);
      _scrollToBottom();
    });
  }

  void _onChanged() {
    if (!mounted) return;
    setState(() {});
    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollCtrl.hasClients) return;
      _scrollCtrl.animateTo(
        _scrollCtrl.position.maxScrollExtent,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  void dispose() {
    _repo.removeListener(_onChanged);
    _inputCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _snack(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(msg)));
  }

  Future<void> _send() async {
    final text = _inputCtrl.text.trim();
    if (text.isEmpty) return;
    try {
      await _repo.sendTextMessage(
        widget.conversationId,
        text,
        replyToText: _replyToText,
      );
      _inputCtrl.clear();
      setState(() => _replyToText = null);
    } catch (e) {
      _snack('$e');
    }
  }

  void _showCampaignPreview(DemoCampaign camp) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        contentPadding: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              camp.imageAsset,
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                height: 120,
                color: context.colors.softBlue,
                alignment: Alignment.center,
                child: const Icon(Icons.volunteer_activism_rounded, size: 42),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '[DEMO] ${camp.title}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    camp.organizer,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppTheme.deepBlue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(camp.description, style: const TextStyle(fontSize: 13)),
                  const SizedBox(height: 10),
                  LinearProgressIndicator(
                    value: camp.progress,
                    minHeight: 7,
                    backgroundColor: context.colors.softBlue,
                    color: AppTheme.deepBlue,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${rupiah(camp.collected)} / ${rupiah(camp.target)}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    context.tr(
                      'Preview demo — tidak membuat transaksi donasi production.',
                      'Demo preview — does not create production donation transactions.',
                    ),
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
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(context.tr('Tutup', 'Close')),
          ),
        ],
      ),
    );
  }

  Future<void> _showAttachmentSheet() async {
    await showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(
                Icons.photo_library_outlined,
                color: AppTheme.deepBlue,
              ),
              title: Text(
                context.tr('Kirim Foto Demo', 'Send Demo Photo'),
              ),
              onTap: () {
                Navigator.pop(ctx);
                _showDemoPhotoPicker();
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.volunteer_activism_outlined,
                color: AppTheme.deepBlue,
              ),
              title: Text(
                context.tr('Bagikan Campaign Demo', 'Share Demo Campaign'),
              ),
              onTap: () {
                Navigator.pop(ctx);
                _showDemoCampaignPicker();
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showDemoPhotoPicker() async {
    const photos = [
      ('Kegiatan Relawan', 'assets/demo/communities/relawan_surabaya.jpg'),
      ('Paket Sembako', 'assets/demo/donations/paket_sembako.jpg'),
      ('Perlengkapan Sekolah', 'assets/demo/donations/perlengkapan_sekolah.jpg'),
      ('Ruang Belajar Baru', 'assets/demo/donations/renovasi_ruang_belajar.jpg'),
    ];
    final chosen = await showModalBottomSheet<(String, String)>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: photos
              .map(
                (p) => ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Image.asset(
                      p.$2,
                      width: 48,
                      height: 36,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: Text(p.$1),
                  onTap: () => Navigator.pop(ctx, p),
                ),
              )
              .toList(),
        ),
      ),
    );
    if (chosen != null) {
      await _repo.sendImageMessage(
        widget.conversationId,
        chosen.$2,
        caption: chosen.$1,
      );
    }
  }

  Future<void> _showDemoCampaignPicker() async {
    final chosen = await showModalBottomSheet<DemoCampaign>(
      context: context,
      builder: (ctx) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: _repo.campaigns
              .map(
                (c) => ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Image.asset(
                      c.imageAsset,
                      width: 48,
                      height: 36,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: Text(c.title, style: const TextStyle(fontSize: 13)),
                  subtitle: Text(
                    c.organizer,
                    style: const TextStyle(fontSize: 11),
                  ),
                  onTap: () => Navigator.pop(ctx, c),
                ),
              )
              .toList(),
        ),
      ),
    );
    if (chosen != null) {
      await _repo.sendDonationShare(widget.conversationId, chosen.id);
    }
  }

  void _showMessageActions(DemoChatMessage msg) {
    const emojis = ['❤️', '🙏', '👍', '😊', '🎉'];
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: emojis.map((e) {
                  return InkWell(
                    onTap: () {
                      Navigator.pop(ctx);
                      _repo.toggleReaction(widget.conversationId, msg.id, e);
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(6),
                      child: Text(e, style: const TextStyle(fontSize: 22)),
                    ),
                  );
                }).toList(),
              ),
            ),
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.reply_rounded),
              title: Text(context.tr('Balas', 'Reply')),
              onTap: () {
                Navigator.pop(ctx);
                setState(() => _replyToText = msg.text);
              },
            ),
            ListTile(
              leading: const Icon(Icons.copy_rounded),
              title: Text(context.tr('Salin', 'Copy')),
              onTap: () {
                Clipboard.setData(ClipboardData(text: msg.text));
                Navigator.pop(ctx);
                _snack(context.tr('Disalin.', 'Copied.'));
              },
            ),
            if (msg.isMe)
              ListTile(
                leading: const Icon(
                  Icons.delete_outline_rounded,
                  color: Colors.red,
                ),
                title: Text(
                  context.tr('Hapus Pesan', 'Delete Message'),
                  style: const TextStyle(color: Colors.red),
                ),
                onTap: () {
                  Navigator.pop(ctx);
                  _repo.deleteMessage(widget.conversationId, msg.id);
                },
              ),
          ],
        ),
      ),
    );
  }

  void _openConversationHeader(DemoChatConversation conv, DemoCommGroup? comm) {
    if (conv.type == 'community') {
      final commId = conv.communityId;
      if (commId == null || commId.isEmpty || comm == null) {
        _snack(
          context.tr(
            'Detail komunitas tidak ditemukan untuk percakapan ini.',
            'Community detail not found for this conversation.',
          ),
        );
        return;
      }
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => DemoCommunityDetailScreen(communityId: commId),
        ),
      );
      return;
    }

    final peer = conv.peerId == null ? null : _repo.userById(conv.peerId!);
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              BantuKitaAvatar(
                name: peer?.displayName ?? conv.title,
                assetPath: peer?.avatarAsset ?? conv.avatarAsset,
                size: 72,
                isOnline: peer?.isOnline ?? conv.isOnline,
              ),
              const SizedBox(height: 12),
              Text(
                peer?.displayName ?? conv.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                ),
              ),
              if (peer != null && peer.username.isNotEmpty)
                Text(
                  '@${peer.username}',
                  style: TextStyle(
                    fontSize: 12,
                    color: context.colors.textSecondary,
                  ),
                ),
              const SizedBox(height: 8),
              Text(
                peer?.bio.isNotEmpty == true
                    ? peer!.bio
                    : (conv.type == 'organization'
                          ? context.tr(
                              'Organisasi / Panti Asuhan (DEMO)',
                              'Organization / Orphanage (DEMO)',
                            )
                          : context.tr('Pengguna Bantu Kita', 'Bantu Kita User')),
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 13),
              ),
              const SizedBox(height: 16),
              if (peer != null && !peer.isOrganization)
                Builder(
                  builder: (_) {
                    final rel = _repo.relationOf(peer.id);
                    return Wrap(
                      spacing: 8,
                      children: [
                        if (rel == DemoFriendRelation.none)
                          ElevatedButton.icon(
                            onPressed: () {
                              _repo.sendFriendRequest(peer.id);
                              Navigator.pop(ctx);
                              _snack('Permintaan pertemanan dikirim.');
                            },
                            icon: const Icon(Icons.person_add_rounded, size: 18),
                            label: const Text('Tambah Teman'),
                          )
                        else if (rel == DemoFriendRelation.incomingRequest)
                          ElevatedButton.icon(
                            onPressed: () {
                              _repo.acceptFriendRequest(peer.id);
                              Navigator.pop(ctx);
                              _snack('Permintaan pertemanan diterima.');
                            },
                            icon: const Icon(Icons.check_rounded, size: 18),
                            label: const Text('Terima'),
                          )
                        else if (rel == DemoFriendRelation.friend)
                          Chip(
                            label: Text(
                              context.tr('Berteman', 'Friends'),
                            ),
                          ),
                        if (rel != DemoFriendRelation.blocked)
                          TextButton.icon(
                            onPressed: () {
                              _repo.blockUser(peer.id);
                              Navigator.pop(ctx);
                              _snack('${peer.displayName} diblokir.');
                            },
                            icon: const Icon(
                              Icons.block_rounded,
                              size: 18,
                              color: Colors.red,
                            ),
                            label: const Text(
                              'Blokir',
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                      ],
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final conv = _repo.conversationById(widget.conversationId);
    if (conv == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Chat')),
        body: Center(
          child: Text(
            context.tr('Percakapan tidak ditemukan.', 'Conversation not found.'),
          ),
        ),
      );
    }

    final isGroup = conv.type == 'community';
    final comm = conv.communityId == null
        ? null
        : _repo.communityById(conv.communityId);
    final blocked = conv.peerId != null &&
        _repo.relationOf(conv.peerId!) == DemoFriendRelation.blocked;
    final leftCommunity = isGroup && comm != null && !comm.isJoined;

    final subtitle = isGroup
        ? '${comm?.memberCount ?? 0} ${context.tr('Anggota', 'Members')} • DEMO'
        : (conv.type == 'organization'
              ? context.tr('Panti / Yayasan • DEMO', 'Organization • DEMO')
              : (conv.isOnline ? 'Online • DEMO' : 'Offline • DEMO'));

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () => _openConversationHeader(conv, comm),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
            child: Row(
              children: [
                BantuKitaAvatar(
                  name: conv.title,
                  assetPath: conv.avatarAsset,
                  size: 38,
                  isOnline: conv.isOnline && !blocked,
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
                        subtitle,
                        style: TextStyle(
                          fontSize: 11,
                          color: conv.isOnline && !isGroup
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
        ),
        actions: [
          if (isGroup)
            IconButton(
              tooltip: context.tr('Info Komunitas', 'Community Info'),
              onPressed: () => _openConversationHeader(conv, comm),
              icon: const Icon(Icons.info_outline_rounded),
            ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollCtrl,
              padding: const EdgeInsets.all(14),
              itemCount: conv.messages.length,
              itemBuilder: (_, i) {
                final msg = conv.messages[i];
                final prev = i > 0 ? conv.messages[i - 1] : null;
                final sameSender = prev != null && prev.senderId == msg.senderId;
                final showSender = isGroup && !msg.isMe && !sameSender;
                final camp = _repo.campaignById(msg.shareCampaignId);

                return Padding(
                  padding: EdgeInsets.only(top: sameSender ? 3 : 10),
                  child: Row(
                    mainAxisAlignment: msg.isMe
                        ? MainAxisAlignment.end
                        : MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      if (isGroup && !msg.isMe)
                        Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: showSender
                              ? BantuKitaAvatar(
                                  name: msg.senderName,
                                  assetPath: msg.senderAvatar,
                                  size: 30,
                                )
                              : const SizedBox(width: 30),
                        ),
                      Flexible(
                        child: GestureDetector(
                          onLongPress: () => _showMessageActions(msg),
                          child: Column(
                            crossAxisAlignment: msg.isMe
                                ? CrossAxisAlignment.end
                                : CrossAxisAlignment.start,
                            children: [
                              if (showSender)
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
                                  camp != null)
                                DonationShareCard(
                                  shareType: 'campaign',
                                  targetId: camp.id,
                                  title: camp.title,
                                  subtitle: camp.organizer,
                                  imageAsset: camp.imageAsset,
                                  collected: camp.collected,
                                  target: camp.target,
                                  isDemo: true,
                                  onAction: () => _showCampaignPreview(camp),
                                )
                              else
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 13,
                                    vertical: 9,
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
                                              '📢 Pengumuman',
                                              '📢 Announcement',
                                            ),
                                            style: const TextStyle(
                                              fontSize: 10,
                                              fontWeight: FontWeight.w800,
                                              color: AppTheme.warning,
                                            ),
                                          ),
                                        ),
                                      if (msg.replyToText != null &&
                                          msg.replyToText!.isNotEmpty)
                                        Container(
                                          margin: const EdgeInsets.only(bottom: 6),
                                          padding: const EdgeInsets.all(6),
                                          decoration: BoxDecoration(
                                            color: msg.isMe
                                                ? Colors.white.withValues(
                                                    alpha: 0.18,
                                                  )
                                                : context.colors.softBlue,
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          child: Text(
                                            msg.replyToText!,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: msg.isMe
                                                  ? Colors.white
                                                  : context.colors.textPrimary,
                                            ),
                                          ),
                                        ),
                                      if (msg.messageType == 'image' &&
                                          msg.imageAsset != null) ...[
                                        GestureDetector(
                                          onTap: () => showDialog<void>(
                                            context: context,
                                            barrierColor: Colors.black87,
                                            builder: (ctx) => Dialog.fullscreen(
                                              backgroundColor: Colors.black,
                                              child: Stack(
                                                children: [
                                                  Center(
                                                    child: InteractiveViewer(
                                                      maxScale: 5,
                                                      child: Image.asset(
                                                        msg.imageAsset!,
                                                      ),
                                                    ),
                                                  ),
                                                  SafeArea(
                                                    child: Align(
                                                      alignment:
                                                          Alignment.topRight,
                                                      child: IconButton(
                                                        onPressed: () =>
                                                            Navigator.pop(ctx),
                                                        icon: const Icon(
                                                          Icons.close_rounded,
                                                          color: Colors.white,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          child: ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            child: Image.asset(
                                              msg.imageAsset!,
                                              width: 220,
                                              height: 140,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                      ],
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
                              if (msg.reactions.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.only(top: 3),
                                  child: Wrap(
                                    spacing: 4,
                                    children: msg.reactions.entries
                                        .where((e) => e.value.isNotEmpty)
                                        .map(
                                          (e) => Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 6,
                                              vertical: 2,
                                            ),
                                            decoration: BoxDecoration(
                                              color: context.colors.surface,
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              border: Border.all(
                                                color: context.colors.border,
                                              ),
                                            ),
                                            child: Text(
                                              '${e.key} ${e.value.length}',
                                              style: const TextStyle(
                                                fontSize: 11,
                                              ),
                                            ),
                                          ),
                                        )
                                        .toList(),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          if (_replyToText != null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              color: context.colors.softBlue,
              child: Row(
                children: [
                  const Icon(
                    Icons.reply_rounded,
                    size: 16,
                    color: AppTheme.deepBlue,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _replyToText!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded, size: 18),
                    onPressed: () => setState(() => _replyToText = null),
                  ),
                ],
              ),
            ),
          if (blocked)
            SafeArea(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                color: Colors.red.withValues(alpha: 0.1),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        context.tr(
                          'Pengguna diblokir.',
                          'User is blocked.',
                        ),
                        style: const TextStyle(fontSize: 13),
                      ),
                    ),
                    TextButton(
                      onPressed: () => _repo.unblockUser(conv.peerId!),
                      child: Text(context.tr('Buka Blokir', 'Unblock')),
                    ),
                  ],
                ),
              ),
            )
          else if (leftCommunity)
            SafeArea(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                color: context.colors.softBlue,
                child: Text(
                  context.tr(
                    'Kamu sudah keluar dari komunitas ini.',
                    'You have left this community.',
                  ),
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 13),
                ),
              ),
            )
          else
            SafeArea(
              child: Container(
                padding: const EdgeInsets.fromLTRB(6, 8, 10, 10),
                decoration: BoxDecoration(
                  color: context.colors.surface,
                  border: Border(top: BorderSide(color: context.colors.border)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    IconButton(
                      tooltip: context.tr('Lampiran', 'Attachment'),
                      onPressed: _showAttachmentSheet,
                      icon: const Icon(Icons.attach_file_rounded),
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
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                        ),
                        onSubmitted: (_) => _send(),
                      ),
                    ),
                    const SizedBox(width: 6),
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
