import 'package:flutter/material.dart';
import '../../../../l10n/app_language.dart';
import '../../../../theme/app_theme.dart';
import '../../messaging/bantu_kita_avatar.dart';
import '../demo_models.dart';
import '../demo_repository.dart';
import 'demo_chat_screen.dart';

/// Hub Pertemanan interaktif lengkap untuk 12 demo users (persisten lokal).
class DemoFriendsView extends StatefulWidget {
  const DemoFriendsView({super.key});

  @override
  State<DemoFriendsView> createState() => _DemoFriendsViewState();
}

class _DemoFriendsViewState extends State<DemoFriendsView> {
  final _repo = DemoRepository.instance;
  final _searchCtrl = TextEditingController();
  String _query = '';

  @override
  void initState() {
    super.initState();
    _repo.addListener(_onChanged);
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _repo.removeListener(_onChanged);
    _searchCtrl.dispose();
    super.dispose();
  }

  void _openUserProfile(DemoUser u) {
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) {
        final rel = _repo.relationOf(u.id);
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                BantuKitaAvatar(
                  name: u.displayName,
                  assetPath: u.avatarAsset,
                  size: 72,
                  isOnline: u.isOnline,
                ),
                const SizedBox(height: 12),
                Text(
                  u.displayName,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  '@${u.username} • ${u.mutualFriendsCount} teman bersama',
                  style: TextStyle(
                    fontSize: 12,
                    color: context.colors.textSecondary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(u.bio, textAlign: TextAlign.center),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(0, 42),
                        ),
                        onPressed: rel == DemoFriendRelation.blocked
                            ? null
                            : () {
                                Navigator.pop(ctx);
                                final conv = _repo.openOrCreateDirectChat(u.id);
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        DemoChatScreen(conversationId: conv.id),
                                  ),
                                );
                              },
                        icon: const Icon(Icons.chat_bubble_outline_rounded),
                        label: Text(context.tr('Pesan', 'Message')),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(0, 42),
                        ),
                        onPressed: () {
                          Navigator.pop(ctx);
                          if (rel == DemoFriendRelation.blocked) {
                            _repo.unblockUser(u.id);
                          } else {
                            _repo.blockUser(u.id);
                          }
                        },
                        child: Text(
                          rel == DemoFriendRelation.blocked
                              ? context.tr('Buka Blokir', 'Unblock')
                              : context.tr('Blokir', 'Block'),
                        ),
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

  @override
  Widget build(BuildContext context) {
    final friends = _repo.usersByRelation(DemoFriendRelation.friend);
    final incoming = _repo.usersByRelation(DemoFriendRelation.incomingRequest);
    final outgoing = _repo.usersByRelation(DemoFriendRelation.outgoingRequest);
    final blocked = _repo.usersByRelation(DemoFriendRelation.blocked);
    final q = _query.trim().toLowerCase();
    final all = _repo.peopleUsers.where((u) {
      if (_repo.relationOf(u.id) == DemoFriendRelation.blocked) return false;
      if (q.isEmpty) return true;
      return u.displayName.toLowerCase().contains(q) ||
          u.username.toLowerCase().contains(q) ||
          u.bio.toLowerCase().contains(q);
    }).toList();

    return DefaultTabController(
      length: 5,
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            color: AppTheme.warning.withValues(alpha: 0.14),
            child: Text(
              '[DEMO] ${friends.length} Teman • ${incoming.length} Masuk • ${outgoing.length} Terkirim • ${blocked.length} Diblokir',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
            ),
          ),
          TabBar(
            isScrollable: true,
            labelColor: AppTheme.deepBlue,
            indicatorColor: AppTheme.deepBlue,
            tabs: [
              Tab(text: 'Teman (${friends.length})'),
              Tab(text: 'Masuk (${incoming.length})'),
              Tab(text: 'Terkirim (${outgoing.length})'),
              Tab(text: 'Cari (${all.length})'),
              Tab(text: 'Diblokir (${blocked.length})'),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
            child: TextField(
              controller: _searchCtrl,
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: context.tr('Cari nama atau bio...', 'Search users...'),
                prefixIcon: const Icon(Icons.search_rounded),
              ),
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                _userList(
                  friends,
                  emptyText: 'Belum ada teman.',
                  trailing: (u) => Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: 'Pesan',
                        icon: const Icon(
                          Icons.chat_bubble_outline_rounded,
                          color: AppTheme.deepBlue,
                        ),
                        onPressed: () {
                          final conv = _repo.openOrCreateDirectChat(u.id);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  DemoChatScreen(conversationId: conv.id),
                            ),
                          );
                        },
                      ),
                      PopupMenuButton<String>(
                        onSelected: (v) {
                          if (v == 'remove') _repo.removeFriend(u.id);
                          if (v == 'block') _repo.blockUser(u.id);
                        },
                        itemBuilder: (_) => const [
                          PopupMenuItem(
                            value: 'remove',
                            child: Text('Hapus Teman'),
                          ),
                          PopupMenuItem(
                            value: 'block',
                            child: Text(
                              'Blokir',
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                _userList(
                  incoming,
                  emptyText: 'Tidak ada permintaan masuk.',
                  trailing: (u) => Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: 'Terima',
                        icon: const Icon(
                          Icons.check_circle_rounded,
                          color: AppTheme.success,
                        ),
                        onPressed: () => _repo.acceptFriendRequest(u.id),
                      ),
                      IconButton(
                        tooltip: 'Tolak',
                        icon: const Icon(
                          Icons.cancel_rounded,
                          color: Colors.red,
                        ),
                        onPressed: () => _repo.rejectFriendRequest(u.id),
                      ),
                    ],
                  ),
                ),
                _userList(
                  outgoing,
                  emptyText: 'Tidak ada permintaan terkirim.',
                  trailing: (u) => TextButton(
                    onPressed: () => _repo.cancelFriendRequest(u.id),
                    child: const Text('Batal'),
                  ),
                ),
                _userList(
                  all,
                  emptyText: 'Tidak ada pengguna yang cocok.',
                  trailing: (u) {
                    final rel = _repo.relationOf(u.id);
                    return switch (rel) {
                      DemoFriendRelation.friend => const Chip(
                        label: Text('Teman', style: TextStyle(fontSize: 11)),
                      ),
                      DemoFriendRelation.incomingRequest => ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(0, 32),
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                        ),
                        onPressed: () => _repo.acceptFriendRequest(u.id),
                        child: const Text(
                          'Terima',
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                      DemoFriendRelation.outgoingRequest => TextButton(
                        onPressed: () => _repo.cancelFriendRequest(u.id),
                        child: const Text('Terkirim'),
                      ),
                      _ => OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(0, 32),
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                        ),
                        onPressed: () => _repo.sendFriendRequest(u.id),
                        child: const Text(
                          'Tambah',
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                    };
                  },
                ),
                _userList(
                  blocked,
                  emptyText: 'Tidak ada pengguna diblokir.',
                  trailing: (u) => TextButton(
                    onPressed: () => _repo.unblockUser(u.id),
                    child: const Text('Buka Blokir'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _userList(
    List<DemoUser> users, {
    required String emptyText,
    required Widget Function(DemoUser u) trailing,
  }) {
    if (users.isEmpty) {
      return Center(
        child: Text(
          emptyText,
          style: TextStyle(color: context.colors.textSecondary),
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: users.length,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (_, i) {
        final u = users[i];
        return Card(
          child: ListTile(
            onTap: () => _openUserProfile(u),
            leading: BantuKitaAvatar(
              name: u.displayName,
              assetPath: u.avatarAsset,
              size: 46,
              isOnline: u.isOnline,
            ),
            title: Text(
              u.displayName,
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
            ),
            subtitle: Text(
              '${u.bio}\n${u.mutualFriendsCount} teman bersama',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12),
            ),
            isThreeLine: true,
            trailing: trailing(u),
          ),
        );
      },
    );
  }
}
