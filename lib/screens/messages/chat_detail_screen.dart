import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../data/dummy_data.dart' show DonationCampaign;
import '../../features/bryan/messaging/bantu_kita_avatar.dart';
import '../../features/bryan/messaging/donation_share_card.dart';
import '../../features/bryan/shared/bryan_widgets.dart';
import '../../features/bryan/social_profile/social_profile_service.dart';
import '../../l10n/app_language.dart';
import '../../models/chat_models.dart';
import '../../models/orphanage.dart';
import '../../providers/auth_provider.dart';
import '../../services/chat_service.dart';
import '../../services/home_feed_service.dart';
import '../../services/orphanage_service.dart';
import '../../theme/app_theme.dart';

/// Chat Detail screen modern Bantu Kita dengan:
/// - Avatar penerima (personal / panti dari Gilbert / komunitas) + tap ke profil
/// - Grouping bubble pesan berurutan + avatar pengirim di grup
/// - Donation Share Card kaya (gambar + progress bar + tombol Lihat Donasi)
/// - Kirim gambar (Galeri/Kamera + kompresi Base64 Spark + fullscreen viewer)
/// - Optimistic send & retry saat gagal, auto-scroll, reply, edit, reaksi, pin
class ChatDetailScreen extends StatefulWidget {
  final ChatRoom room;
  final DonationCampaign? campaignContext;

  const ChatDetailScreen({
    super.key,
    required this.room,
    this.campaignContext,
  });

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final _chatService = ChatService();
  final _orphanageService = OrphanageService();
  final _socialService = SocialProfileService();
  final _inputController = TextEditingController();
  final _searchController = TextEditingController();
  final _scrollController = ScrollController();

  late final Stream<ChatRoom?> _roomStream;
  late final Stream<List<PublicProfile>> _profilesStream;
  late final Stream<List<Orphanage>> _orphanagesStream;
  late final Stream<List<String>> _typingStream;
  Stream<List<ChatMessage>>? _messagesStream;

  Timer? _typingTimer;
  bool _wasMember = false;
  bool _sending = false;
  bool _uploadingImage = false;
  bool _joining = false;
  bool _searching = false;
  String _searchQuery = '';
  String _lastReadSignature = '';
  int _lastMessageCount = 0;
  ChatMessage? _replyingTo;
  ChatMessage? _editingMessage;

  bool _dismissContextBanner = false;

  // Pesan gagal untuk tombol retry lokal
  String? _failedText;

  @override
  void initState() {
    super.initState();
    _roomStream = _chatService.watchChat(widget.room.id);
    _profilesStream = _chatService.watchAllProfiles();
    _orphanagesStream = _orphanageService.watchOrphanages();
    _typingStream = _chatService.watchTypingUsers(widget.room.id);
    final ctxCamp = widget.campaignContext;
    if (ctxCamp != null && _inputController.text.isEmpty) {
      _inputController.text =
          'Halo, saya ingin bertanya mengenai program ${ctxCamp.title}.';
    }
    final uid = _chatService.currentUid;
    if (uid != null && widget.room.isMember(uid)) {
      _wasMember = true;
      _messagesStream = _chatService.watchMessages(widget.room.id);
    }
  }

  @override
  void dispose() {
    _typingTimer?.cancel();
    _chatService.setTyping(chatId: widget.room.id, isTyping: false);
    _inputController.dispose();
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _showSnack(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
      );
    });
  }

  void _onInputChanged(String text) {
    _typingTimer?.cancel();
    if (text.trim().isNotEmpty) {
      _chatService.setTyping(chatId: widget.room.id, isTyping: true);
      _typingTimer = Timer(const Duration(seconds: 4), () {
        _chatService.setTyping(chatId: widget.room.id, isTyping: false);
      });
    } else {
      _chatService.setTyping(chatId: widget.room.id, isTyping: false);
    }
  }

  Future<void> _send([String? overrideText]) async {
    final text = (overrideText ?? _inputController.text).trim();
    if (text.isEmpty || _sending) return;
    setState(() {
      _sending = true;
      _failedText = null;
    });
    try {
      if (_editingMessage != null && overrideText == null) {
        await _chatService.editMessage(
          chatId: widget.room.id,
          messageId: _editingMessage!.id,
          newText: text,
        );
        _editingMessage = null;
      } else {
        await _chatService.sendMessage(
          chatId: widget.room.id,
          text: text,
          replyToId: _replyingTo?.id,
          replyToText: _replyingTo?.text,
        );
        _replyingTo = null;
      }
      if (overrideText == null) _inputController.clear();
      _chatService.setTyping(chatId: widget.room.id, isTyping: false);
      _scrollToBottom();
    } catch (e) {
      setState(() => _failedText = text);
      _showSnack(
        isPermissionDenied(e) && _editingMessage != null
            ? context.tr(
                'Edit pesan memerlukan deploy patch rules Bryan.',
                'Editing messages requires Bryan\'s rules patch.',
              )
            : context.tr('Gagal mengirim pesan: $e', 'Failed to send: $e'),
      );
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  Future<void> _pickAndSendImage(ImageSource source) async {
    try {
      final file = await ImagePicker().pickImage(
        source: source,
        maxWidth: 1280,
        maxHeight: 1280,
        imageQuality: 80,
      );
      if (file == null || !mounted) return;
      setState(() {
        _uploadingImage = true;
        _sending = true;
      });
      await _chatService.sendImageMessage(
        chatId: widget.room.id,
        photo: file,
        caption: _inputController.text.trim(),
      );
      _inputController.clear();
      _scrollToBottom();
    } catch (e) {
      _showSnack(
        context.tr('Gagal mengirim gambar: $e', 'Failed to send image: $e'),
      );
    } finally {
      if (mounted) {
        setState(() {
          _uploadingImage = false;
          _sending = false;
        });
      }
    }
  }

  Future<void> _showEmojiQuickPicker() async {
    const emojis = ['😊', '🙏', '❤️', '👍', '🎉', '🤝', '💙', '✨'];
    await showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Wrap(
            spacing: 12,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: emojis
                .map(
                  (e) => InkWell(
                    borderRadius: BorderRadius.circular(24),
                    onTap: () {
                      Navigator.pop(ctx);
                      _inputController.text = '${_inputController.text}$e';
                      _inputController.selection = TextSelection.fromPosition(
                        TextPosition(offset: _inputController.text.length),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(6),
                      child: Text(e, style: const TextStyle(fontSize: 28)),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ),
    );
  }

  Future<void> _showAttachmentMenu() async {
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
              title: Text(context.tr('Pilih dari Galeri', 'Pick from Gallery')),
              onTap: () {
                Navigator.pop(ctx);
                _pickAndSendImage(ImageSource.gallery);
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.camera_alt_outlined,
                color: AppTheme.deepBlue,
              ),
              title: Text(context.tr('Ambil Foto Kamera', 'Take Photo')),
              onTap: () {
                Navigator.pop(ctx);
                _pickAndSendImage(ImageSource.camera);
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.volunteer_activism_outlined,
                color: AppTheme.deepBlue,
              ),
              title: Text(
                context.tr(
                  'Bagikan Kampanye / Panti',
                  'Share Campaign / Orphanage',
                ),
              ),
              onTap: () {
                Navigator.pop(ctx);
                showShareToChatSheet(
                  context,
                  shareType: 'campaign',
                  targetId: '',
                  title: 'Mari Berbagi Kebaikan Bersama Bantu Kita',
                  subtitle: 'Bantu Kita',
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showMessageActions(ChatMessage msg, String currentUid) async {
    final isMe = msg.senderId == currentUid;
    const emojis = ['❤️', '🙏', '👍', '😊', '🎉'];
    await showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: emojis.map((emoji) {
                  final reacted =
                      msg.reactions[emoji]?.contains(currentUid) ?? false;
                  return InkWell(
                    borderRadius: BorderRadius.circular(24),
                    onTap: () async {
                      Navigator.pop(ctx);
                      try {
                        await _chatService.toggleReaction(
                          chatId: widget.room.id,
                          messageId: msg.id,
                          emoji: emoji,
                          currentlyReacted: reacted,
                        );
                      } catch (e) {
                        _showSnack(
                          isPermissionDenied(e)
                              ? context.tr(
                                  'Reaksi memerlukan deploy patch rules Bryan.',
                                  'Reactions require Bryan\'s rules patch.',
                                )
                              : '$e',
                        );
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: reacted ? context.colors.softBlue : null,
                        shape: BoxShape.circle,
                      ),
                      child: Text(emoji, style: const TextStyle(fontSize: 22)),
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
                setState(() {
                  _editingMessage = null;
                  _replyingTo = msg;
                });
              },
            ),
            ListTile(
              leading: const Icon(Icons.copy_rounded),
              title: Text(context.tr('Salin Teks', 'Copy Text')),
              onTap: () {
                Clipboard.setData(ClipboardData(text: msg.text));
                Navigator.pop(ctx);
                _showSnack(context.tr('Disalin.', 'Copied.'));
              },
            ),
            ListTile(
              leading: Icon(
                msg.pinned ? Icons.push_pin_outlined : Icons.push_pin_rounded,
              ),
              title: Text(
                msg.pinned
                    ? context.tr('Lepas Sematan', 'Unpin')
                    : context.tr('Sematkan Pesan', 'Pin Message'),
              ),
              onTap: () async {
                Navigator.pop(ctx);
                try {
                  await _chatService.togglePinMessage(
                    chatId: widget.room.id,
                    messageId: msg.id,
                    pinned: !msg.pinned,
                  );
                } catch (e) {
                  _showSnack(
                    isPermissionDenied(e)
                        ? context.tr(
                            'Pin pesan memerlukan deploy patch rules Bryan.',
                            'Pinning requires Bryan\'s rules patch.',
                          )
                        : '$e',
                  );
                }
              },
            ),
            if (isMe && msg.messageType == 'text')
              ListTile(
                leading: const Icon(Icons.edit_outlined),
                title: Text(context.tr('Edit Pesan', 'Edit Message')),
                onTap: () {
                  Navigator.pop(ctx);
                  setState(() {
                    _replyingTo = null;
                    _editingMessage = msg;
                    _inputController.text = msg.text;
                  });
                },
              ),
            if (isMe)
              ListTile(
                leading: const Icon(
                  Icons.delete_outline_rounded,
                  color: Colors.red,
                ),
                title: Text(
                  context.tr('Hapus Pesan', 'Delete Message'),
                  style: const TextStyle(color: Colors.red),
                ),
                onTap: () async {
                  Navigator.pop(ctx);
                  try {
                    await _chatService.deleteMessage(
                      chatId: widget.room.id,
                      messageId: msg.id,
                    );
                  } catch (e) {
                    _showSnack('$e');
                  }
                },
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _join() async {
    if (_joining) return;
    setState(() => _joining = true);
    try {
      await _chatService.joinCommunity(widget.room.id);
      if (!mounted) return;
      _showSnack(context.tr('Berhasil bergabung.', 'Joined group.'));
    } catch (e) {
      _showSnack('$e');
    } finally {
      if (mounted) setState(() => _joining = false);
    }
  }

  Future<void> _leave(ChatRoom room) async {
    final yes = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(context.tr('Keluar dari grup?', 'Leave group?')),
        content: Text(
          context.tr(
            'Kamu tidak akan menerima pesan baru dari "${room.title}".',
            'You will stop receiving messages from "${room.title}".',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(context.tr('Batal', 'Cancel')),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(0, 40),
              backgroundColor: Colors.red,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(context.tr('Keluar', 'Leave')),
          ),
        ],
      ),
    );
    if (yes != true || !mounted) return;
    try {
      await _chatService.leaveCommunity(room.id);
      if (mounted) Navigator.pop(context);
    } catch (e) {
      _showSnack('$e');
    }
  }

  void _markReadIfNeeded(List<ChatMessage> messages, String currentUid) {
    final unreadIds = messages
        .where((m) => m.senderId != currentUid && !m.readBy.contains(currentUid))
        .map((m) => m.id)
        .join(',');
    if (unreadIds.isEmpty || unreadIds == _lastReadSignature) return;
    _lastReadSignature = unreadIds;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _chatService.markMessagesAsRead(widget.room.id, messages);
    });
  }

  void _openProfileHeader({
    required ChatRoom room,
    required String? peerId,
    required Orphanage? orphan,
    required bool isMember,
  }) {
    if (room.isCommunity) {
      final commId = room.communityId;
      if (commId != null && commId.isNotEmpty) {
        Navigator.pushNamed(context, '/community-detail', arguments: commId);
      } else {
        // Legacy community chat tanpa communityId: tampilkan info grup in-place,
        // jangan pernah mengarahkan ke Explore Communities.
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
                    name: room.title.isEmpty ? 'Komunitas' : room.title,
                    fallbackIcon: Icons.groups_rounded,
                    size: 64,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    room.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${room.members.length} ${context.tr('anggota grup', 'members')}',
                    style: TextStyle(
                      fontSize: 12,
                      color: context.colors.textSecondary,
                    ),
                  ),
                  if (room.description.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Text(room.description, textAlign: TextAlign.center),
                  ],
                  const SizedBox(height: 16),
                  if (isMember)
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red,
                        side: const BorderSide(color: Colors.red),
                      ),
                      onPressed: () {
                        Navigator.pop(ctx);
                        _leave(room);
                      },
                      icon: const Icon(Icons.exit_to_app_rounded),
                      label: Text(
                        context.tr('Keluar dari Grup', 'Leave Group'),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      }
    } else if (orphan != null) {
      Navigator.pushNamed(context, '/orphanage-profile', arguments: orphan.id);
    } else if (peerId != null && peerId.isNotEmpty) {
      Navigator.pushNamed(context, '/social-profile', arguments: peerId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentUid = context.watch<AuthProvider>().uid;
    return StreamBuilder<ChatRoom?>(
      stream: _roomStream,
      initialData: widget.room,
      builder: (context, roomSnap) {
        final room = roomSnap.data ?? widget.room;
        final isMember = currentUid != null && room.isMember(currentUid);

        if (isMember && !_wasMember) {
          _wasMember = true;
          _messagesStream = _chatService.watchMessages(room.id);
        } else if (!isMember && _wasMember) {
          _wasMember = false;
          _messagesStream = null;
        }

        return StreamBuilder<List<Orphanage>>(
          stream: _orphanagesStream,
          builder: (context, orphSnap) {
            final orphanByOwner = <String, Orphanage>{};
            for (final o in orphSnap.data ?? const <Orphanage>[]) {
              if (o.ownerUid.isNotEmpty) orphanByOwner[o.ownerUid] = o;
            }
            return StreamBuilder<List<PublicProfile>>(
              stream: _profilesStream,
              builder: (context, profileSnap) {
                final profileMap = {
                  for (final p in profileSnap.data ?? const <PublicProfile>[])
                    p.uid: p,
                };
                final peerId =
                    currentUid == null ? null : room.otherMemberId(currentUid);
                final peer = peerId == null ? null : profileMap[peerId];
                final orphan = peerId == null ? null : orphanByOwner[peerId];
                final title = room.isCommunity
                    ? room.title
                    : (orphan?.name ?? peer?.name ?? room.title);

                return Scaffold(
                  resizeToAvoidBottomInset: true,
                  appBar: AppBar(
                    titleSpacing: 0,
                    title: _searching
                        ? TextField(
                            controller: _searchController,
                            autofocus: true,
                            onChanged: (v) => setState(() => _searchQuery = v),
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: context.tr(
                                'Cari pesan...',
                                'Search messages...',
                              ),
                            ),
                          )
                        : InkWell(
                            borderRadius: BorderRadius.circular(10),
                            onTap: () => _openProfileHeader(
                              room: room,
                              peerId: peerId,
                              orphan: orphan,
                              isMember: isMember,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 4,
                                horizontal: 2,
                              ),
                              child: Row(
                                children: [
                                  BantuKitaAvatar(
                                    name: title.isEmpty ? 'Chat' : title,
                                    networkUrl: room.isCommunity
                                        ? null
                                        : orphan?.photoUrl,
                                    photoBase64: room.isCommunity
                                        ? null
                                        : peer?.photoBase64,
                                    fallbackIcon: room.isCommunity
                                        ? Icons.groups_rounded
                                        : (orphan != null
                                              ? Icons.home_work_rounded
                                              : Icons.person_rounded),
                                    size: 38,
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: StreamBuilder<List<String>>(
                                      stream: _typingStream,
                                      builder: (_, typingSnap) {
                                        final typing =
                                            typingSnap.data ?? const <String>[];
                                        final sub = typing.isNotEmpty
                                            ? context.tr(
                                                'Sedang mengetik...',
                                                'Typing...',
                                              )
                                            : (room.isCommunity
                                                  ? '${room.members.length} ${context.tr('anggota grup', 'members')}'
                                                  : (orphan != null
                                                        ? context.tr(
                                                            'Panti Asuhan',
                                                            'Orphanage',
                                                          )
                                                        : context.tr(
                                                            'Chat Langsung',
                                                            'Direct Chat',
                                                          )));
                                        return Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              title.isEmpty ? 'Chat' : title,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                            Text(
                                              sub,
                                              style: TextStyle(
                                                fontSize: 11,
                                                color: typing.isNotEmpty
                                                    ? AppTheme.success
                                                    : context
                                                          .colors
                                                          .textSecondary,
                                              ),
                                            ),
                                          ],
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                    actions: [
                      if (isMember)
                        IconButton(
                          onPressed: () => setState(() {
                            _searching = !_searching;
                            if (!_searching) {
                              _searchQuery = '';
                              _searchController.clear();
                            }
                          }),
                          icon: Icon(
                            _searching
                                ? Icons.close_rounded
                                : Icons.search_rounded,
                          ),
                        ),
                      PopupMenuButton<String>(
                        onSelected: (v) async {
                          if (v == 'profile') {
                            _openProfileHeader(
                              room: room,
                              peerId: peerId,
                              orphan: orphan,
                              isMember: isMember,
                            );
                          } else if (v == 'mute') {
                            await _socialService
                                .toggleChatFlag(
                                  field: 'mutedChatIds',
                                  chatId: room.id,
                                  enabled: true,
                                )
                                .catchError((_) {});
                            _showSnack(
                              context.tr('Chat dibisukan.', 'Muted.'),
                            );
                          } else if (v == 'archive') {
                            await _socialService
                                .toggleChatFlag(
                                  field: 'archivedChatIds',
                                  chatId: room.id,
                                  enabled: true,
                                )
                                .catchError((_) {});
                            _showSnack(
                              context.tr('Chat diarsipkan.', 'Archived.'),
                            );
                          } else if (v == 'leave') {
                            await _leave(room);
                          }
                        },
                        itemBuilder: (_) => [
                          PopupMenuItem(
                            value: 'profile',
                            child: Text(
                              context.tr('Lihat Profil', 'View Profile'),
                            ),
                          ),
                          PopupMenuItem(
                            value: 'mute',
                            child: Text(
                              context.tr('Bisukan Notifikasi', 'Mute Chat'),
                            ),
                          ),
                          PopupMenuItem(
                            value: 'archive',
                            child: Text(context.tr('Arsipkan', 'Archive')),
                          ),
                          if (room.isCommunity && isMember)
                            PopupMenuItem(
                              value: 'leave',
                              child: Text(
                                context.tr('Keluar dari Grup', 'Leave Group'),
                                style: const TextStyle(color: Colors.red),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                  body: currentUid == null
                      ? Center(
                          child: Text(
                            context.tr(
                              'Silakan login untuk mengirim pesan.',
                              'Please sign in to send messages.',
                            ),
                          ),
                        )
                      : !isMember
                      ? _JoinCommunityView(
                          room: room,
                          joining: _joining,
                          onJoin: _join,
                        )
                      : Column(
                          children: [
                            if (widget.campaignContext != null &&
                                !_dismissContextBanner)
                              _CampaignContextBanner(
                                campaign: widget.campaignContext!,
                                onDismiss: () => setState(
                                  () => _dismissContextBanner = true,
                                ),
                              ),
                            Expanded(
                              child: StreamBuilder<List<ChatMessage>>(
                                stream: _messagesStream,
                                builder: (context, msgSnap) {
                                  if (msgSnap.hasError) {
                                    return Center(
                                      child: Padding(
                                        padding: const EdgeInsets.all(24),
                                        child: Text(
                                          context.tr(
                                            'Gagal memuat pesan: ${msgSnap.error}',
                                            'Failed to load messages: ${msgSnap.error}',
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    );
                                  }
                                  if (msgSnap.connectionState ==
                                          ConnectionState.waiting &&
                                      !msgSnap.hasData) {
                                    return const Center(
                                      child: CircularProgressIndicator(),
                                    );
                                  }
                                  final all =
                                      msgSnap.data ?? const <ChatMessage>[];
                                  _markReadIfNeeded(all, currentUid);
                                  if (all.length != _lastMessageCount) {
                                    _lastMessageCount = all.length;
                                    _scrollToBottom();
                                  }

                                  final pinned = all
                                      .where((m) => m.pinned)
                                      .toList();
                                  final q = _searchQuery.trim().toLowerCase();
                                  final messages = q.isEmpty
                                      ? all
                                      : all
                                            .where(
                                              (m) => m.text
                                                  .toLowerCase()
                                                  .contains(q),
                                            )
                                            .toList();

                                  return Column(
                                    children: [
                                      if (pinned.isNotEmpty)
                                        Container(
                                          width: double.infinity,
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 14,
                                            vertical: 8,
                                          ),
                                          color: context.colors.softBlue,
                                          child: Row(
                                            children: [
                                              const Icon(
                                                Icons.push_pin_rounded,
                                                size: 16,
                                                color: AppTheme.deepBlue,
                                              ),
                                              const SizedBox(width: 8),
                                              Expanded(
                                                child: Text(
                                                  pinned.last.text,
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      Expanded(
                                        child: messages.isEmpty
                                            ? Center(
                                                child: Text(
                                                  context.tr(
                                                    'Belum ada pesan. Mulai obrolan sekarang!',
                                                    'No messages yet. Say hello!',
                                                  ),
                                                  style: TextStyle(
                                                    color: context
                                                        .colors
                                                        .textSecondary,
                                                  ),
                                                ),
                                              )
                                            : ListView.builder(
                                                controller: _scrollController,
                                                padding: const EdgeInsets.all(
                                                  14,
                                                ),
                                                itemCount: messages.length,
                                                itemBuilder: (_, index) {
                                                  final msg = messages[index];
                                                  final prev = index > 0
                                                      ? messages[index - 1]
                                                      : null;
                                                  final sameSender =
                                                      prev != null &&
                                                      prev.senderId ==
                                                          msg.senderId;
                                                  final isMe =
                                                      msg.senderId ==
                                                      currentUid;
                                                  final senderProfile =
                                                      profileMap[msg.senderId];
                                                  final senderName =
                                                      senderProfile?.name ??
                                                      context.tr(
                                                        'Pengguna',
                                                        'User',
                                                      );
                                                  return _MessageRow(
                                                    msg: msg,
                                                    isMe: isMe,
                                                    isGroup: room.isCommunity,
                                                    showAvatarAndName:
                                                        room.isCommunity &&
                                                        !isMe &&
                                                        !sameSender,
                                                    tightTopSpacing: sameSender,
                                                    senderName: senderName,
                                                    senderPhotoBase64:
                                                        senderProfile
                                                            ?.photoBase64,
                                                    onLongPress: () =>
                                                        _showMessageActions(
                                                          msg,
                                                          currentUid,
                                                        ),
                                                  );
                                                },
                                              ),
                                      ),
                                    ],
                                  );
                                },
                              ),
                            ),
                            if (_uploadingImage)
                              const LinearProgressIndicator(minHeight: 2),
                            if (_failedText != null)
                              Container(
                                width: double.infinity,
                                color: Colors.red.withValues(alpha: 0.12),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 6,
                                ),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.error_outline_rounded,
                                      size: 16,
                                      color: Colors.red,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        context.tr(
                                          'Gagal mengirim: "$_failedText"',
                                          'Failed to send: "$_failedText"',
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(fontSize: 12),
                                      ),
                                    ),
                                    TextButton(
                                      onPressed: () => _send(_failedText),
                                      child: Text(
                                        context.tr('Kirim Ulang', 'Retry'),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            if (_replyingTo != null || _editingMessage != null)
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 8,
                                ),
                                color: context.colors.softBlue,
                                child: Row(
                                  children: [
                                    Icon(
                                      _editingMessage != null
                                          ? Icons.edit_rounded
                                          : Icons.reply_rounded,
                                      size: 16,
                                      color: AppTheme.deepBlue,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        _editingMessage?.text ??
                                            _replyingTo?.text ??
                                            '',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(fontSize: 12),
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(
                                        Icons.close_rounded,
                                        size: 18,
                                      ),
                                      onPressed: () => setState(() {
                                        _replyingTo = null;
                                        _editingMessage = null;
                                      }),
                                    ),
                                  ],
                                ),
                              ),
                            SafeArea(
                              child: Container(
                                padding: const EdgeInsets.fromLTRB(
                                  6,
                                  8,
                                  10,
                                  10,
                                ),
                                decoration: BoxDecoration(
                                  color: context.colors.surface,
                                  border: Border(
                                    top: BorderSide(
                                      color: context.colors.border,
                                    ),
                                  ),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    IconButton(
                                      tooltip: 'Emoji',
                                      onPressed: _showEmojiQuickPicker,
                                      icon: const Icon(
                                        Icons.emoji_emotions_outlined,
                                      ),
                                    ),
                                    IconButton(
                                      tooltip: context.tr(
                                        'Lampiran',
                                        'Attachment',
                                      ),
                                      onPressed: _sending
                                          ? null
                                          : _showAttachmentMenu,
                                      icon: const Icon(
                                        Icons.attach_file_rounded,
                                      ),
                                    ),
                                    Expanded(
                                      child: TextField(
                                        controller: _inputController,
                                        minLines: 1,
                                        maxLines: 4,
                                        maxLength: 2000,
                                        onChanged: _onInputChanged,
                                        textCapitalization:
                                            TextCapitalization.sentences,
                                        decoration: InputDecoration(
                                          counterText: '',
                                          hintText: context.tr(
                                            'Tulis pesan...',
                                            'Write a message...',
                                          ),
                                          contentPadding:
                                              const EdgeInsets.symmetric(
                                                horizontal: 14,
                                                vertical: 10,
                                              ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    IconButton.filled(
                                      onPressed: _sending ? null : _send,
                                      style: IconButton.styleFrom(
                                        backgroundColor: AppTheme.deepBlue,
                                      ),
                                      icon: _sending
                                          ? const SizedBox(
                                              width: 18,
                                              height: 18,
                                              child: CircularProgressIndicator(
                                                color: Colors.white,
                                                strokeWidth: 2,
                                              ),
                                            )
                                          : Icon(
                                              _editingMessage != null
                                                  ? Icons.check_rounded
                                                  : Icons.send_rounded,
                                              color: Colors.white,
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
            );
          },
        );
      },
    );
  }
}

class _MessageRow extends StatelessWidget {
  final ChatMessage msg;
  final bool isMe;
  final bool isGroup;
  final bool showAvatarAndName;
  final bool tightTopSpacing;
  final String senderName;
  final String? senderPhotoBase64;
  final VoidCallback onLongPress;

  const _MessageRow({
    required this.msg,
    required this.isMe,
    required this.isGroup,
    required this.showAvatarAndName,
    required this.tightTopSpacing,
    required this.senderName,
    required this.senderPhotoBase64,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final bg = msg.isAnnouncement
        ? AppTheme.warning.withValues(alpha: 0.14)
        : (isMe ? AppTheme.deepBlue : context.colors.surface);
    final fg = (isMe && !msg.isAnnouncement)
        ? Colors.white
        : context.colors.textPrimary;

    return Padding(
      padding: EdgeInsets.only(top: tightTopSpacing ? 3 : 10),
      child: Row(
        mainAxisAlignment: isMe
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (isGroup && !isMe)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: showAvatarAndName
                  ? BantuKitaAvatar(
                      name: senderName,
                      photoBase64: senderPhotoBase64,
                      size: 30,
                    )
                  : const SizedBox(width: 30),
            ),
          Flexible(
            child: GestureDetector(
              onLongPress: onLongPress,
              child: Column(
                crossAxisAlignment: isMe
                    ? CrossAxisAlignment.end
                    : CrossAxisAlignment.start,
                children: [
                  if (showAvatarAndName)
                    Padding(
                      padding: const EdgeInsets.only(left: 4, bottom: 3),
                      child: Text(
                        senderName,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.deepBlue,
                        ),
                      ),
                    ),
                  if (msg.isShare)
                    _LiveShareCard(
                      meta: msg.shareMeta!,
                      senderName: isGroup && !isMe ? senderName : null,
                      timestamp: formatChatTime(
                        msg.createdAt,
                        isEnglish: context.isEnglish,
                      ),
                    )
                  else
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 13,
                        vertical: 9,
                      ),
                      constraints: const BoxConstraints(maxWidth: 280),
                      decoration: BoxDecoration(
                        color: bg,
                        borderRadius: BorderRadius.circular(14),
                        border: isMe && !msg.isAnnouncement
                            ? null
                            : Border.all(
                                color: msg.isAnnouncement
                                    ? AppTheme.warning
                                    : context.colors.border,
                              ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (msg.isAnnouncement)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: Text(
                                context.tr('Pengumuman', 'Announcement'),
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
                                color: isMe
                                    ? Colors.white.withValues(alpha: 0.16)
                                    : context.colors.softBlue,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                msg.replyToText!,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(fontSize: 11, color: fg),
                              ),
                            ),
                          if (msg.isImage) ...[
                            _ImageThumb(base64: msg.photoBase64),
                            if (msg.text != '[Foto]') const SizedBox(height: 6),
                          ],
                          if (!msg.isImage || msg.text != '[Foto]')
                            Text(
                              msg.text,
                              style: TextStyle(color: fg, fontSize: 14),
                            ),
                          const SizedBox(height: 4),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (msg.pinned)
                                Padding(
                                  padding: const EdgeInsets.only(right: 4),
                                  child: Icon(
                                    Icons.push_pin_rounded,
                                    size: 11,
                                    color: isMe
                                        ? Colors.white70
                                        : context.colors.textSecondary,
                                  ),
                                ),
                              if (msg.editedAt != null)
                                Padding(
                                  padding: const EdgeInsets.only(right: 4),
                                  child: Text(
                                    context.tr('diedit', 'edited'),
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontStyle: FontStyle.italic,
                                      color: isMe
                                          ? Colors.white70
                                          : context.colors.textSecondary,
                                    ),
                                  ),
                                ),
                              Text(
                                formatChatTime(
                                  msg.createdAt,
                                  isEnglish: context.isEnglish,
                                ),
                                style: TextStyle(
                                  fontSize: 10,
                                  color: isMe && !msg.isAnnouncement
                                      ? Colors.white70
                                      : context.colors.textSecondary,
                                ),
                              ),
                              if (isMe) ...[
                                const SizedBox(width: 4),
                                Icon(
                                  msg.readBy.length > 1
                                      ? Icons.done_all_rounded
                                      : Icons.done_rounded,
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
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: context.colors.border,
                                  ),
                                ),
                                child: Text(
                                  '${e.key} ${e.value.length}',
                                  style: const TextStyle(fontSize: 11),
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
  }
}

class _CampaignContextBanner extends StatelessWidget {
  final DonationCampaign campaign;
  final VoidCallback onDismiss;

  const _CampaignContextBanner({
    required this.campaign,
    required this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(12, 8, 6, 8),
      decoration: BoxDecoration(
        color: context.colors.softBlue,
        border: Border(bottom: BorderSide(color: context.colors.border)),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: campaign.coverColor.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(campaign.coverIcon, color: campaign.coverColor, size: 22),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr(
                    'Anda sedang bertanya tentang:',
                    'You are asking about:',
                  ),
                  style: TextStyle(
                    fontSize: 10,
                    color: context.colors.textSecondary,
                  ),
                ),
                Text(
                  campaign.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  campaign.organizer,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppTheme.deepBlue,
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pushNamed(
              context,
              '/donation-detail',
              arguments: campaign,
            ),
            child: Text(
              context.tr('Lihat', 'View'),
              style: const TextStyle(fontSize: 12),
            ),
          ),
          IconButton(
            tooltip: context.tr('Tutup', 'Dismiss'),
            onPressed: onDismiss,
            icon: const Icon(Icons.close_rounded, size: 16),
          ),
        ],
      ),
    );
  }
}

class _LiveShareCard extends StatelessWidget {
  final Map<String, String> meta;
  final String? senderName;
  final String? timestamp;

  const _LiveShareCard({
    required this.meta,
    this.senderName,
    this.timestamp,
  });

  @override
  Widget build(BuildContext context) {
    final shareType = meta['shareType'] ?? 'campaign';
    final targetId = meta['targetId'] ?? '';
    final fallbackTitle = meta['title'] ?? 'Bantu Kita';
    final fallbackSub = meta['subtitle'] ?? '';
    final caption = meta['caption'];

    if (shareType == 'need' && targetId.isNotEmpty) {
      return StreamBuilder<NeedRecord?>(
        stream: OrphanageService().watchNeed(targetId),
        builder: (_, snap) {
          final n = snap.data;
          if (snap.connectionState == ConnectionState.active && n == null) {
            return DonationShareCard(
              shareType: shareType,
              targetId: '',
              title: context.tr(
                'Kebutuhan tidak tersedia',
                'Need unavailable',
              ),
              subtitle: fallbackTitle,
              caption: caption,
              senderName: senderName,
              timestamp: timestamp,
            );
          }
          return DonationShareCard(
            shareType: shareType,
            targetId: targetId,
            title: n?.title ?? fallbackTitle,
            subtitle: n?.orphanageName ?? fallbackSub,
            description: n?.description,
            statusLabel: n == null
                ? null
                : '${n.collectedQty}/${n.targetQty} ${n.unit}',
            caption: caption,
            senderName: senderName,
            timestamp: timestamp,
            onAction: () => Navigator.pushNamed(
              context,
              '/orphanage-need',
              arguments: targetId,
            ),
          );
        },
      );
    }

    if (shareType != 'campaign' || targetId.isEmpty) {
      return DonationShareCard(
        shareType: shareType,
        targetId: targetId,
        title: fallbackTitle,
        subtitle: fallbackSub,
        caption: caption,
        senderName: senderName,
        timestamp: timestamp,
      );
    }

    return FutureBuilder<DonationCampaign?>(
      future: HomeFeedService().getCampaignById(targetId),
      builder: (_, snap) {
        final camp = snap.data;
        if (snap.connectionState == ConnectionState.done && camp == null) {
          return DonationShareCard(
            shareType: shareType,
            targetId: '',
            title: context.tr('Campaign tidak tersedia', 'Campaign unavailable'),
            subtitle: fallbackTitle,
            caption: caption,
            senderName: senderName,
            timestamp: timestamp,
          );
        }
        return DonationShareCard(
          shareType: shareType,
          targetId: targetId,
          title: camp?.title ?? fallbackTitle,
          subtitle: camp?.organizer ?? fallbackSub,
          description: camp?.description,
          collected: camp?.collected,
          target: camp?.target,
          caption: caption,
          senderName: senderName,
          timestamp: timestamp,
          onAction: camp == null
              ? null
              : () => Navigator.pushNamed(
                    context,
                    '/donation-detail',
                    arguments: camp,
                  ),
        );
      },
    );
  }
}

class _ImageThumb extends StatelessWidget {
  final String base64;

  const _ImageThumb({required this.base64});

  @override
  Widget build(BuildContext context) {
    try {
      final bytes = base64Decode(base64);
      return GestureDetector(
        onTap: () => showFullscreenBase64Image(context, base64),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 230, maxHeight: 200),
            child: Image.memory(
              bytes,
              fit: BoxFit.contain,
              errorBuilder: (_, _, _) => Container(
                width: 200,
                height: 110,
                color: context.colors.softBlue,
                alignment: Alignment.center,
                child: const Icon(Icons.broken_image_outlined),
              ),
            ),
          ),
        ),
      );
    } on FormatException {
      return Container(
        width: 200,
        height: 90,
        decoration: BoxDecoration(
          color: context.colors.softBlue,
          borderRadius: BorderRadius.circular(10),
        ),
        alignment: Alignment.center,
        child: const Icon(Icons.broken_image_outlined),
      );
    }
  }
}

class _JoinCommunityView extends StatelessWidget {
  final ChatRoom room;
  final bool joining;
  final VoidCallback onJoin;

  const _JoinCommunityView({
    required this.room,
    required this.joining,
    required this.onJoin,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                BantuKitaAvatar(
                  name: room.title,
                  fallbackIcon: Icons.groups_rounded,
                  size: 68,
                ),
                const SizedBox(height: 14),
                Text(
                  room.title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${room.members.length} ${context.tr('anggota bergabung', 'members joined')}',
                  style: TextStyle(
                    fontSize: 12,
                    color: context.colors.textSecondary,
                  ),
                ),
                if (room.description.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(
                    room.description,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: context.colors.textSecondary,
                    ),
                  ),
                ],
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: joining ? null : onJoin,
                  icon: joining
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(Icons.group_add_rounded),
                  label: Text(
                    context.tr(
                      'Gabung Grup untuk Mulai Chat',
                      'Join Group to Start Chatting',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
