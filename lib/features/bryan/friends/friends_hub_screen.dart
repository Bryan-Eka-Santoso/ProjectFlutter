import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../l10n/app_language.dart';
import '../../../models/chat_models.dart';
import '../../../providers/auth_provider.dart';
import '../../../services/chat_service.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/user_avatar.dart';
import '../demo/demo_repository.dart';
import '../demo/screens/demo_friends_view.dart';
import '../shared/bryan_widgets.dart';
import '../social_profile/social_profile_models.dart';
import '../social_profile/social_profile_service.dart';
import 'friends_models.dart';
import 'friends_service.dart';

/// Hub Pertemanan: Cari Teman, Permintaan, Daftar Teman, dan Diblokir.
class FriendsHubScreen extends StatefulWidget {
  const FriendsHubScreen({super.key});

  @override
  State<FriendsHubScreen> createState() => _FriendsHubScreenState();
}

class _FriendsHubScreenState extends State<FriendsHubScreen> {
  final _friendsService = FriendsService();
  final _chatService = ChatService();
  final _socialService = SocialProfileService();
  final _searchCtrl = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  void _snack(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(msg)));
  }

  Future<void> _openChat(PublicProfile profile) async {
    try {
      final room = await _chatService.getOrCreateDirectChat(
        otherUid: profile.uid,
        otherName: profile.name,
      );
      if (!mounted) return;
      await Navigator.pushNamed(context, '/chat-detail', arguments: room);
    } catch (e) {
      _snack(context.tr('Gagal membuka chat: $e', 'Failed to open chat: $e'));
    }
  }

  @override
  Widget build(BuildContext context) {
    if (DemoRepository.instance.demoMode) {
      return Scaffold(
        appBar: AppBar(
          title: Text('[DEMO] ${context.tr('Pertemanan', 'Friends')}'),
        ),
        body: const DemoFriendsView(),
      );
    }
    final auth = context.watch<AuthProvider>();
    final uid = auth.uid;
    final myName = auth.user?.name ?? 'Pengguna';

    if (uid == null) {
      return Scaffold(
        appBar: AppBar(title: Text(context.tr('Pertemanan', 'Friends'))),
        body: Center(
          child: Text(
            context.tr(
              'Silakan login untuk menggunakan fitur pertemanan.',
              'Please sign in to use friends features.',
            ),
          ),
        ),
      );
    }

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: Text(context.tr('Pertemanan', 'Friends')),
          actions: [
            IconButton(
              tooltip: context.tr('Profil Sosial Saya', 'My Social Profile'),
              onPressed: () => Navigator.pushNamed(
                context,
                '/social-profile',
                arguments: uid,
              ),
              icon: const Icon(Icons.manage_accounts_outlined),
            ),
          ],
          bottom: TabBar(
            isScrollable: true,
            labelColor: AppTheme.deepBlue,
            indicatorColor: AppTheme.deepBlue,
            tabs: [
              Tab(text: context.tr('Teman', 'Friends')),
              Tab(text: context.tr('Permintaan', 'Requests')),
              Tab(text: context.tr('Cari Teman', 'Find')),
              Tab(text: context.tr('Diblokir', 'Blocked')),
            ],
          ),
        ),
        body: StreamBuilder<List<PublicProfile>>(
          stream: _chatService.watchOtherProfiles(),
          builder: (context, profileSnap) {
            final profiles = profileSnap.data ?? const <PublicProfile>[];
            final profileMap = {for (final p in profiles) p.uid: p};

            return StreamBuilder<List<SocialProfile>>(
              stream: _socialService.watchAllPublic(),
              builder: (context, socialSnap) {
                final socialMap = {
                  for (final s in socialSnap.data ?? const <SocialProfile>[])
                    s.uid: s,
                };

                return StreamBuilder<List<FriendshipRecord>>(
                  stream: _friendsService.watchMyFriendships(),
                  builder: (context, friendSnap) {
                    final rulesBlocked = friendSnap.hasError &&
                        isPermissionDenied(friendSnap.error!);
                    final friendships =
                        friendSnap.data ?? const <FriendshipRecord>[];
                    final relationByUser = <String, FriendshipRecord>{};
                    for (final f in friendships) {
                      final other = f.otherUserId(uid);
                      if (other != null) relationByUser[other] = f;
                    }

                    return StreamBuilder<List<BlockRecord>>(
                      stream: _friendsService.watchMyBlocks(),
                      builder: (context, blockSnap) {
                        final blocks = blockSnap.data ?? const <BlockRecord>[];
                        final blockedIds = {
                          for (final b in blocks) b.blockedId,
                        };

                        final accepted = friendships
                            .where(
                              (f) =>
                                  f.relationFor(uid) ==
                                  FriendshipStatus.accepted,
                            )
                            .toList();
                        final requests = friendships
                            .where(
                              (f) =>
                                  f.relationFor(uid) ==
                                      FriendshipStatus.pendingReceived ||
                                  f.relationFor(uid) ==
                                      FriendshipStatus.pendingSent,
                            )
                            .toList();

                        final q = _query.trim().toLowerCase();
                        final searchable = profiles.where((p) {
                          if (blockedIds.contains(p.uid)) return false;
                          if (q.isEmpty) return true;
                          final s = socialMap[p.uid];
                          return p.name.toLowerCase().contains(q) ||
                              (s?.username.toLowerCase().contains(q) ??
                                  false) ||
                              (s?.bio.toLowerCase().contains(q) ?? false);
                        }).toList();

                        return Column(
                          children: [
                            if (rulesBlocked)
                              const Padding(
                                padding: EdgeInsets.fromLTRB(16, 12, 16, 0),
                                child: RulesPendingBanner(
                                  collectionLabel: 'friendships / user_blocks',
                                ),
                              ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                              child: TextField(
                                controller: _searchCtrl,
                                onChanged: (v) => setState(() => _query = v),
                                decoration: InputDecoration(
                                  hintText: context.tr(
                                    'Cari nama atau @username...',
                                    'Search name or @username...',
                                  ),
                                  prefixIcon: const Icon(Icons.search_rounded),
                                ),
                              ),
                            ),
                            Expanded(
                              child: TabBarView(
                                children: [
                                  // 1. Friends List
                                  _buildFriendsList(accepted, profileMap, uid),
                                  // 2. Friend Requests
                                  _buildRequestsList(
                                    requests,
                                    profileMap,
                                    uid,
                                    myName,
                                  ),
                                  // 3. Find Friends
                                  _buildFindList(
                                    searchable,
                                    socialMap,
                                    relationByUser,
                                    uid,
                                    myName,
                                  ),
                                  // 4. Blocked Users
                                  _buildBlockedList(blocks, profileMap),
                                ],
                              ),
                            ),
                          ],
                        );
                      },
                    );
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildFriendsList(
    List<FriendshipRecord> accepted,
    Map<String, PublicProfile> profileMap,
    String uid,
  ) {
    if (accepted.isEmpty) {
      return Center(
        child: Text(
          context.tr(
            'Belum ada teman. Buka tab "Cari Teman" untuk mulai terhubung.',
            'No friends yet. Open the "Find" tab to connect.',
          ),
          textAlign: TextAlign.center,
          style: TextStyle(color: context.colors.textSecondary),
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: accepted.length,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (_, i) {
        final f = accepted[i];
        final otherUid = f.otherUserId(uid) ?? '';
        final p =
            profileMap[otherUid] ??
            PublicProfile(uid: otherUid, name: 'Pengguna');
        return Card(
          child: ListTile(
            onTap: () =>
                Navigator.pushNamed(context, '/social-profile', arguments: p.uid),
            leading: UserAvatar(photoBase64: p.photoBase64, radius: 22),
            title: Text(
              p.name,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            subtitle: Text(
              p.isOrphanage
                  ? context.tr('Panti Asuhan', 'Orphanage')
                  : context.tr('Teman Bantu Kita', 'Bantu Kita Friend'),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  tooltip: context.tr('Kirim Pesan', 'Message'),
                  onPressed: () => _openChat(p),
                  icon: const Icon(
                    Icons.chat_bubble_outline_rounded,
                    color: AppTheme.deepBlue,
                  ),
                ),
                PopupMenuButton<String>(
                  onSelected: (val) async {
                    try {
                      if (val == 'remove') {
                        await _friendsService.removeOrCancelFriendship(f.id);
                        _snack(context.tr('Pertemanan dihapus.', 'Friend removed.'));
                      } else if (val == 'block') {
                        await _friendsService.blockUser(p.uid);
                        _snack(context.tr('Pengguna diblokir.', 'User blocked.'));
                      }
                    } catch (e) {
                      _snack('$e');
                    }
                  },
                  itemBuilder: (_) => [
                    PopupMenuItem(
                      value: 'remove',
                      child: Text(context.tr('Hapus Teman', 'Remove Friend')),
                    ),
                    PopupMenuItem(
                      value: 'block',
                      child: Text(
                        context.tr('Blokir Pengguna', 'Block User'),
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildRequestsList(
    List<FriendshipRecord> requests,
    Map<String, PublicProfile> profileMap,
    String uid,
    String myName,
  ) {
    if (requests.isEmpty) {
      return Center(
        child: Text(
          context.tr(
            'Tidak ada permintaan pertemanan.',
            'No friend requests.',
          ),
          style: TextStyle(color: context.colors.textSecondary),
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: requests.length,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (_, i) {
        final f = requests[i];
        final otherUid = f.otherUserId(uid) ?? '';
        final p =
            profileMap[otherUid] ??
            PublicProfile(uid: otherUid, name: 'Pengguna');
        final incoming = f.relationFor(uid) == FriendshipStatus.pendingReceived;
        return Card(
          child: ListTile(
            leading: UserAvatar(photoBase64: p.photoBase64, radius: 22),
            title: Text(
              p.name,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            subtitle: Text(
              incoming
                  ? context.tr('Ingin berteman denganmu', 'Wants to be friends')
                  : context.tr('Menunggu persetujuan', 'Pending approval'),
            ),
            trailing: incoming
                ? Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: context.tr('Terima', 'Accept'),
                        onPressed: () async {
                          try {
                            await _friendsService.acceptRequest(
                              record: f,
                              myName: myName,
                            );
                            _snack(context.tr('Berteman!', 'Accepted!'));
                          } catch (e) {
                            _snack('$e');
                          }
                        },
                        icon: const Icon(
                          Icons.check_circle_rounded,
                          color: AppTheme.success,
                        ),
                      ),
                      IconButton(
                        tooltip: context.tr('Tolak', 'Reject'),
                        onPressed: () async {
                          try {
                            await _friendsService.removeOrCancelFriendship(f.id);
                            _snack(
                              context.tr('Permintaan ditolak.', 'Declined.'),
                            );
                          } catch (e) {
                            _snack('$e');
                          }
                        },
                        icon: const Icon(
                          Icons.cancel_rounded,
                          color: Colors.red,
                        ),
                      ),
                    ],
                  )
                : TextButton(
                    onPressed: () async {
                      try {
                        await _friendsService.removeOrCancelFriendship(f.id);
                        _snack(
                          context.tr('Permintaan dibatalkan.', 'Cancelled.'),
                        );
                      } catch (e) {
                        _snack('$e');
                      }
                    },
                    child: Text(context.tr('Batal', 'Cancel')),
                  ),
          ),
        );
      },
    );
  }

  Widget _buildFindList(
    List<PublicProfile> users,
    Map<String, SocialProfile> socialMap,
    Map<String, FriendshipRecord> relationByUser,
    String uid,
    String myName,
  ) {
    if (users.isEmpty) {
      return Center(
        child: Text(
          context.tr('Tidak ada pengguna yang cocok.', 'No matching users.'),
          style: TextStyle(color: context.colors.textSecondary),
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: users.length,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (_, i) {
        final p = users[i];
        final s = socialMap[p.uid];
        final rel = relationByUser[p.uid]?.relationFor(uid) ?? FriendshipStatus.none;
        final subtitle = s != null && s.bio.isNotEmpty
            ? s.bio
            : (s != null && s.username.isNotEmpty
                  ? '@${s.username}'
                  : (p.isOrphanage
                        ? context.tr('Panti Asuhan', 'Orphanage')
                        : context.tr('Donatur / Relawan', 'Donor / Volunteer')));
        return Card(
          child: ListTile(
            onTap: () =>
                Navigator.pushNamed(context, '/social-profile', arguments: p.uid),
            leading: UserAvatar(photoBase64: p.photoBase64, radius: 22),
            title: Text(
              p.name,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            subtitle: Text(
              subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: switch (rel) {
              FriendshipStatus.accepted => const Chip(
                label: Text('Teman', style: TextStyle(fontSize: 11)),
              ),
              FriendshipStatus.pendingSent => Chip(
                label: Text(
                  context.tr('Terkirim', 'Sent'),
                  style: const TextStyle(fontSize: 11),
                ),
              ),
              FriendshipStatus.pendingReceived => ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(0, 34),
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                ),
                onPressed: () async {
                  final f = relationByUser[p.uid]!;
                  try {
                    await _friendsService.acceptRequest(
                      record: f,
                      myName: myName,
                    );
                  } catch (e) {
                    _snack('$e');
                  }
                },
                child: Text(
                  context.tr('Terima', 'Accept'),
                  style: const TextStyle(fontSize: 12),
                ),
              ),
              FriendshipStatus.none => OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(0, 34),
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                ),
                onPressed: () async {
                  try {
                    await _friendsService.sendFriendRequest(
                      targetUid: p.uid,
                      myName: myName,
                    );
                    _snack(
                      context.tr(
                        'Permintaan pertemanan dikirim.',
                        'Friend request sent.',
                      ),
                    );
                  } catch (e) {
                    _snack('$e');
                  }
                },
                icon: const Icon(Icons.person_add_alt_1_rounded, size: 16),
                label: Text(
                  context.tr('Tambah', 'Add'),
                  style: const TextStyle(fontSize: 12),
                ),
              ),
            },
          ),
        );
      },
    );
  }

  Widget _buildBlockedList(
    List<BlockRecord> blocks,
    Map<String, PublicProfile> profileMap,
  ) {
    if (blocks.isEmpty) {
      return Center(
        child: Text(
          context.tr(
            'Tidak ada pengguna yang diblokir.',
            'No blocked users.',
          ),
          style: TextStyle(color: context.colors.textSecondary),
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: blocks.length,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (_, i) {
        final b = blocks[i];
        final p =
            profileMap[b.blockedId] ??
            PublicProfile(uid: b.blockedId, name: 'Pengguna');
        return Card(
          child: ListTile(
            leading: UserAvatar(photoBase64: p.photoBase64, radius: 22),
            title: Text(p.name),
            trailing: TextButton(
              onPressed: () async {
                try {
                  await _friendsService.unblockUser(b.blockedId);
                  _snack(context.tr('Blokir dibuka.', 'User unblocked.'));
                } catch (e) {
                  _snack('$e');
                }
              },
              child: Text(context.tr('Buka Blokir', 'Unblock')),
            ),
          ),
        );
      },
    );
  }
}
