import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../features/bryan/messaging/bantu_kita_avatar.dart';
import '../../features/bryan/shared/bryan_widgets.dart';
import '../../features/bryan/social_profile/social_profile_models.dart';
import '../../features/bryan/social_profile/social_profile_service.dart';
import '../../l10n/app_language.dart';
import '../../models/chat_models.dart';
import '../../models/orphanage.dart';
import '../../providers/auth_provider.dart';
import '../../services/chat_service.dart';
import '../../services/orphanage_service.dart';
import '../../theme/app_theme.dart';

enum _InboxFilter { all, personal, orphanage, community, unread }

/// Inbox Pesan modern Bantu Kita dengan filter lengkap, unread badge, serta
/// avatar asli dari Vincent (`profiles`) & Gilbert (`orphanages`).
class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key});

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  final _chatService = ChatService();
  final _orphanageService = OrphanageService();
  final _socialService = SocialProfileService();
  final _searchCtrl = TextEditingController();

  String _query = '';
  _InboxFilter _filter = _InboxFilter.all;
  String? _lastUid;

  late Stream<List<ChatRoom>> _directStream;
  late Stream<List<ChatRoom>> _communityStream;
  late Stream<List<PublicProfile>> _profilesStream;
  late Stream<List<Orphanage>> _orphanagesStream;
  late Stream<SocialProfile> _mySocialStream;

  @override
  void initState() {
    super.initState();
    _initStreams(null);
  }

  void _initStreams(String? uid) {
    _lastUid = uid;
    _directStream = _chatService.watchDirectChats();
    _communityStream = _chatService.watchCommunityChats();
    _profilesStream = _chatService.watchOtherProfiles();
    _orphanagesStream = _orphanageService.watchOrphanages();
    _mySocialStream = _socialService.watchProfile(uid ?? '');
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  String _formatPreview(ChatRoom room) {
    final last = room.lastMessage.trim();
    if (last.isEmpty) {
      return context.tr('Belum ada pesan', 'No messages yet');
    }
    if (last.startsWith('📷') || last == '[Foto]') {
      return '📷 Foto';
    }
    if (last.startsWith('💙')) {
      return '❤️ Membagikan campaign donasi';
    }
    return last;
  }

  Future<void> _showRoomActions(
    ChatRoom room, {
    required bool isPinned,
    required bool isMuted,
    required bool isArchived,
  }) async {
    await showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(
                isPinned ? Icons.push_pin_outlined : Icons.push_pin_rounded,
              ),
              title: Text(
                isPinned
                    ? context.tr('Lepas Sematan', 'Unpin')
                    : context.tr('Sematkan', 'Pin Chat'),
              ),
              onTap: () {
                Navigator.pop(ctx);
                _socialService
                    .toggleChatFlag(
                      field: 'pinnedChatIds',
                      chatId: room.id,
                      enabled: !isPinned,
                    )
                    .catchError((_) {});
              },
            ),
            ListTile(
              leading: Icon(
                isMuted
                    ? Icons.notifications_active_outlined
                    : Icons.notifications_off_outlined,
              ),
              title: Text(
                isMuted
                    ? context.tr('Bunyikan', 'Unmute')
                    : context.tr('Bisukan', 'Mute'),
              ),
              onTap: () {
                Navigator.pop(ctx);
                _socialService
                    .toggleChatFlag(
                      field: 'mutedChatIds',
                      chatId: room.id,
                      enabled: !isMuted,
                    )
                    .catchError((_) {});
              },
            ),
            ListTile(
              leading: Icon(
                isArchived ? Icons.unarchive_outlined : Icons.archive_outlined,
              ),
              title: Text(
                isArchived
                    ? context.tr('Batal Arsip', 'Unarchive')
                    : context.tr('Arsipkan', 'Archive'),
              ),
              onTap: () {
                Navigator.pop(ctx);
                _socialService
                    .toggleChatFlag(
                      field: 'archivedChatIds',
                      chatId: room.id,
                      enabled: !isArchived,
                    )
                    .catchError((_) {});
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentUid = context.watch<AuthProvider>().uid;
    if (currentUid != _lastUid) {
      _initStreams(currentUid);
    }

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 16,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.tr('Pesan', 'Messages'),
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              context.tr(
                'Tetap terhubung dan sebarkan kebaikan',
                'Stay connected and spread kindness',
              ),
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: context.colors.textSecondary,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: context.tr('Pesan Baru', 'New Message'),
            onPressed: () => Navigator.pushNamed(context, '/new-message'),
            icon: const Icon(Icons.edit_square),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'messages_new_fab',
        backgroundColor: AppTheme.deepBlue,
        foregroundColor: Colors.white,
        onPressed: () => Navigator.pushNamed(context, '/new-message'),
        icon: const Icon(Icons.chat_rounded),
        label: Text(context.tr('Mulai Chat', 'New Chat')),
      ),
      body: Column(
        children: [
          // Quick navigation row
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(0, 38),
                    ),
                    onPressed: () => Navigator.pushNamed(context, '/friends'),
                    icon: const Icon(Icons.people_alt_outlined, size: 18),
                    label: Text(
                      context.tr('Pertemanan', 'Friends'),
                      style: const TextStyle(fontSize: 13),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(0, 38),
                    ),
                    onPressed: () =>
                        Navigator.pushNamed(context, '/communities'),
                    icon: const Icon(Icons.groups_outlined, size: 18),
                    label: Text(
                      context.tr('Komunitas', 'Communities'),
                      style: const TextStyle(fontSize: 13),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Search Bar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 6),
            child: TextField(
              controller: _searchCtrl,
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: context.tr(
                  'Cari teman, panti, komunitas, atau pesan...',
                  'Search friends, orphanages, communities, or messages...',
                ),
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _query.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.clear_rounded),
                        onPressed: () {
                          _searchCtrl.clear();
                          setState(() => _query = '');
                        },
                      ),
              ),
            ),
          ),
          // Filter chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Row(
              children: [
                _chip(_InboxFilter.all, context.tr('Semua', 'All')),
                _chip(_InboxFilter.personal, context.tr('Personal', 'Direct')),
                _chip(
                  _InboxFilter.orphanage,
                  context.tr('Panti & Yayasan', 'Orphanages'),
                ),
                _chip(
                  _InboxFilter.community,
                  context.tr('Komunitas', 'Communities'),
                ),
                _chip(
                  _InboxFilter.unread,
                  context.tr('Belum Dibaca', 'Unread'),
                ),
              ],
            ),
          ),
          Expanded(
            child: _buildLiveInbox(currentUid),
          ),
        ],
      ),
    );
  }

  Widget _chip(_InboxFilter f, String label) {
    final selected = _filter == f;
    return Padding(
      padding: const EdgeInsets.only(right: 6),
      child: ChoiceChip(
        label: Text(label, style: const TextStyle(fontSize: 12)),
        selected: selected,
        selectedColor: context.colors.softBlue,
        onSelected: (_) => setState(() => _filter = f),
      ),
    );
  }

  Widget _buildLiveInbox(String? currentUid) {
    if (currentUid == null) {
      return _EmptyState(
        text: context.tr(
          'Silakan login untuk melihat percakapanmu.',
          'Please sign in to view your conversations.',
        ),
        onStartChat: () => Navigator.pushNamed(context, '/login'),
        buttonLabel: context.tr('Masuk', 'Sign In'),
      );
    }

    return StreamBuilder<SocialProfile>(
      stream: _mySocialStream,
      builder: (_, socialSnap) {
        final social = socialSnap.data ?? SocialProfile(uid: currentUid);
        return StreamBuilder<List<Orphanage>>(
          stream: _orphanagesStream,
          builder: (_, orphSnap) {
            final orphanByOwner = <String, Orphanage>{};
            for (final o in orphSnap.data ?? const <Orphanage>[]) {
              if (o.ownerUid.isNotEmpty) orphanByOwner[o.ownerUid] = o;
            }
            return StreamBuilder<List<PublicProfile>>(
              stream: _profilesStream,
              builder: (_, profileSnap) {
                final profileMap = {
                  for (final p in profileSnap.data ?? const <PublicProfile>[])
                    p.uid: p,
                };
                return StreamBuilder<List<ChatRoom>>(
                  stream: _directStream,
                  builder: (_, directSnap) {
                    return StreamBuilder<List<ChatRoom>>(
                      stream: _communityStream,
                      builder: (_, commSnap) {
                        if (directSnap.hasError || commSnap.hasError) {
                          final err = directSnap.error ?? commSnap.error;
                          return Center(
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.error_outline_rounded,
                                    size: 48,
                                    color: Colors.red,
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    context.tr(
                                      'Gagal memuat percakapan:\n$err',
                                      'Failed to load conversations:\n$err',
                                    ),
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(fontSize: 13),
                                  ),
                                  const SizedBox(height: 12),
                                  ElevatedButton.icon(
                                    style: ElevatedButton.styleFrom(
                                      minimumSize: const Size(0, 40),
                                    ),
                                    onPressed: () =>
                                        setState(() => _initStreams(_lastUid)),
                                    icon: const Icon(Icons.refresh_rounded),
                                    label: Text(
                                      context.tr('Coba Lagi', 'Retry'),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }

                        final loading =
                            directSnap.connectionState ==
                                ConnectionState.waiting &&
                            !directSnap.hasData &&
                            commSnap.connectionState ==
                                ConnectionState.waiting &&
                            !commSnap.hasData;
                        if (loading) {
                          return ListView.separated(
                            padding: const EdgeInsets.all(16),
                            itemCount: 4,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 10),
                            itemBuilder: (_, _) => const SkeletonBox(height: 76),
                          );
                        }

                        final merged = <String, ChatRoom>{};
                        for (final r in directSnap.data ?? const <ChatRoom>[]) {
                          merged[r.id] = r;
                        }
                        for (final r in commSnap.data ?? const <ChatRoom>[]) {
                          merged[r.id] = r;
                        }

                        final q = _query.trim().toLowerCase();
                        final rooms = merged.values.where((room) {
                          if (social.archivedChatIds.contains(room.id)) {
                            return false;
                          }
                          final peerId = room.otherMemberId(currentUid);
                          final peer = peerId == null ? null : profileMap[peerId];
                          final orphan =
                              peerId == null ? null : orphanByOwner[peerId];
                          final isOrphanChat = !room.isCommunity &&
                              (orphan != null || peer?.isOrphanage == true);

                          final passFilter = switch (_filter) {
                            _InboxFilter.all => true,
                            _InboxFilter.personal =>
                              !room.isCommunity && !isOrphanChat,
                            _InboxFilter.orphanage => isOrphanChat,
                            _InboxFilter.community => room.isCommunity,
                            _InboxFilter.unread => true, // disaring per badge
                          };
                          if (!passFilter) return false;
                          if (q.isEmpty) return true;
                          final title = room.isCommunity
                              ? room.title
                              : (orphan?.name ?? peer?.name ?? room.title);
                          return title.toLowerCase().contains(q) ||
                              room.lastMessage.toLowerCase().contains(q);
                        }).toList();

                        rooms.sort((a, b) {
                          final pinA =
                              social.pinnedChatIds.contains(a.id) ? 1 : 0;
                          final pinB =
                              social.pinnedChatIds.contains(b.id) ? 1 : 0;
                          if (pinA != pinB) return pinB.compareTo(pinA);
                          final tA = a.lastAt ?? a.createdAt ?? DateTime(0);
                          final tB = b.lastAt ?? b.createdAt ?? DateTime(0);
                          return tB.compareTo(tA);
                        });

                        if (rooms.isEmpty) {
                          return _EmptyState(
                            text: context.tr(
                              'Belum ada percakapan. Mulai terhubung dengan teman dan komunitas!',
                              'No conversations yet. Start connecting with friends and communities!',
                            ),
                            onStartChat: () =>
                                Navigator.pushNamed(context, '/new-message'),
                          );
                        }

                        return ListView.separated(
                          padding: const EdgeInsets.fromLTRB(16, 8, 16, 92),
                          itemCount: rooms.length,
                          separatorBuilder: (_, _) => const SizedBox(height: 8),
                          itemBuilder: (_, i) {
                            final room = rooms[i];
                            final peerId = room.otherMemberId(currentUid);
                            final peer =
                                peerId == null ? null : profileMap[peerId];
                            final orphan =
                                peerId == null ? null : orphanByOwner[peerId];
                            final isMember = room.isMember(currentUid);
                            final isPinned = social.pinnedChatIds.contains(
                              room.id,
                            );
                            final isMuted = social.mutedChatIds.contains(
                              room.id,
                            );

                            final displayName = room.isCommunity
                                ? room.title
                                : (orphan?.name ??
                                      peer?.name ??
                                      (room.title.isEmpty
                                          ? 'Chat'
                                          : room.title));

                            return _LiveRoomTile(
                              room: room,
                              displayName: displayName,
                              preview: _formatPreview(room),
                              avatar: BantuKitaAvatar(
                                name: displayName,
                                networkUrl:
                                    room.isCommunity ? null : orphan?.photoUrl,
                                photoBase64:
                                    room.isCommunity ? null : peer?.photoBase64,
                                fallbackIcon: room.isCommunity
                                    ? Icons.groups_rounded
                                    : (orphan != null ||
                                              peer?.isOrphanage == true)
                                    ? Icons.home_work_rounded
                                    : Icons.person_rounded,
                                size: 50,
                              ),
                              isPinned: isPinned,
                              isMuted: isMuted,
                              isMember: isMember,
                              onlyUnread: _filter == _InboxFilter.unread,
                              chatService: _chatService,
                              onTap: () => Navigator.pushNamed(
                                context,
                                '/chat-detail',
                                arguments: room,
                              ),
                              onLongPress: () => _showRoomActions(
                                room,
                                isPinned: isPinned,
                                isMuted: isMuted,
                                isArchived: social.archivedChatIds.contains(
                                  room.id,
                                ),
                              ),
                            );
                          },
                        );
                      },
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }
}

class _LiveRoomTile extends StatelessWidget {
  final ChatRoom room;
  final String displayName;
  final String preview;
  final Widget avatar;
  final bool isPinned;
  final bool isMuted;
  final bool isMember;
  final bool onlyUnread;
  final ChatService chatService;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  const _LiveRoomTile({
    required this.room,
    required this.displayName,
    required this.preview,
    required this.avatar,
    required this.isPinned,
    required this.isMuted,
    required this.isMember,
    required this.onlyUnread,
    required this.chatService,
    required this.onTap,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    Widget buildCard(int unread) {
      if (onlyUnread && unread <= 0) return const SizedBox.shrink();
      return Card(
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 6,
          ),
          onTap: onTap,
          onLongPress: onLongPress,
          leading: avatar,
          title: Row(
            children: [
              if (isPinned)
                const Padding(
                  padding: EdgeInsets.only(right: 4),
                  child: Icon(
                    Icons.push_pin_rounded,
                    size: 14,
                    color: AppTheme.deepBlue,
                  ),
                ),
              Expanded(
                child: Text(
                  displayName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: unread > 0 ? FontWeight.w800 : FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
              ),
              if (isMuted)
                Icon(
                  Icons.notifications_off_outlined,
                  size: 14,
                  color: context.colors.textSecondary,
                ),
            ],
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 3),
            child: Text(
              preview,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 13,
                fontWeight: unread > 0 ? FontWeight.w600 : FontWeight.normal,
                color: unread > 0
                    ? context.colors.textPrimary
                    : context.colors.textSecondary,
              ),
            ),
          ),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                formatChatTime(
                  room.lastAt ?? room.createdAt,
                  isEnglish: context.isEnglish,
                ),
                style: TextStyle(
                  fontSize: 11,
                  color: unread > 0
                      ? AppTheme.deepBlue
                      : context.colors.textSecondary,
                  fontWeight: unread > 0 ? FontWeight.w700 : FontWeight.normal,
                ),
              ),
              if (unread > 0) ...[
                const SizedBox(height: 5),
                _PillBadge(count: unread),
              ],
            ],
          ),
        ),
      );
    }

    if (!isMember) return buildCard(0);
    return StreamBuilder<int>(
      stream: chatService.watchUnreadCount(room.id),
      builder: (_, snap) => buildCard(snap.data ?? 0),
    );
  }
}

class _PillBadge extends StatelessWidget {
  final int count;
  const _PillBadge({required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: AppTheme.deepBlue,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        count > 99 ? '99+' : '$count',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final String text;
  final VoidCallback onStartChat;
  final String? buttonLabel;

  const _EmptyState({
    required this.text,
    required this.onStartChat,
    this.buttonLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.forum_outlined,
              size: 56,
              color: context.colors.textSecondary,
            ),
            const SizedBox(height: 12),
            Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(color: context.colors.textSecondary),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(0, 42),
                padding: const EdgeInsets.symmetric(horizontal: 18),
              ),
              onPressed: onStartChat,
              icon: const Icon(Icons.chat_rounded),
              label: Text(buttonLabel ?? context.tr('Mulai Chat', 'Start Chat')),
            ),
          ],
        ),
      ),
    );
  }
}
