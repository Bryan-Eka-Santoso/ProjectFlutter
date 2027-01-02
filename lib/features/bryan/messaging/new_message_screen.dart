import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../l10n/app_language.dart';
import '../../../models/chat_models.dart';
import '../../../models/orphanage.dart';
import '../../../providers/auth_provider.dart';
import '../../../services/chat_service.dart';
import '../../../services/orphanage_service.dart';
import '../../../theme/app_theme.dart';
import 'bantu_kita_avatar.dart';

/// Layar New Message: cari teman, pengguna, panti asuhan (Gilbert), dan komunitas.
class NewMessageScreen extends StatefulWidget {
  const NewMessageScreen({super.key});

  @override
  State<NewMessageScreen> createState() => _NewMessageScreenState();
}

class _NewMessageScreenState extends State<NewMessageScreen> {
  final _chatService = ChatService();
  final _orphanageService = OrphanageService();
  final _searchCtrl = TextEditingController();
  String _query = '';
  bool _opening = false;

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _startDirectChat({
    required String otherUid,
    required String otherName,
  }) async {
    if (_opening) return;
    setState(() => _opening = true);
    try {
      final room = await _chatService.getOrCreateDirectChat(
        otherUid: otherUid,
        otherName: otherName,
      );
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, '/chat-detail', arguments: room);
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
      if (mounted) setState(() => _opening = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentUid = context.watch<AuthProvider>().uid;
    final q = _query.trim().toLowerCase();

    return Scaffold(
      appBar: AppBar(title: Text(context.tr('Pesan Baru', 'New Message'))),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: TextField(
                controller: _searchCtrl,
                onChanged: (v) => setState(() => _query = v),
                decoration: InputDecoration(
                  hintText: context.tr(
                    'Cari teman, panti asuhan, atau komunitas...',
                    'Search friends, orphanages, or communities...',
                  ),
                  prefixIcon: const Icon(Icons.search_rounded),
                ),
              ),
            ),
            Expanded(
              child: currentUid == null
                  ? Center(
                      child: Text(
                        context.tr(
                          'Silakan login untuk memulai percakapan.',
                          'Please sign in to start a conversation.',
                        ),
                      ),
                    )
                  : ListView(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
                    children: [
                      _SectionTitle(
                        context.tr('Panti & Yayasan', 'Orphanages'),
                      ),
                      StreamBuilder<List<Orphanage>>(
                        stream: _orphanageService.watchOrphanages(),
                        builder: (_, snap) {
                          final list = (snap.data ?? const <Orphanage>[])
                              .where(
                                (p) =>
                                    p.ownerUid.isNotEmpty &&
                                    p.ownerUid != currentUid &&
                                    (q.isEmpty ||
                                        p.name.toLowerCase().contains(q) ||
                                        p.address.toLowerCase().contains(q)),
                              )
                              .toList();
                          if (list.isEmpty) {
                            return _EmptyLine(
                              context.tr(
                                'Belum ada panti yang cocok.',
                                'No matching orphanages.',
                              ),
                            );
                          }
                          return Column(
                            children: list
                                .map(
                                  (p) => Card(
                                    margin: const EdgeInsets.only(bottom: 8),
                                    child: ListTile(
                                      leading: BantuKitaAvatar(
                                        name: p.name,
                                        networkUrl: p.photoUrl,
                                        fallbackIcon: Icons.home_work_rounded,
                                        size: 44,
                                      ),
                                      title: Text(
                                        p.name,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      subtitle: Text(
                                        p.address,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      trailing: const Icon(
                                        Icons.chat_bubble_outline_rounded,
                                        color: AppTheme.deepBlue,
                                      ),
                                      onTap: () => _startDirectChat(
                                        otherUid: p.ownerUid,
                                        otherName: p.name,
                                      ),
                                    ),
                                  ),
                                )
                                .toList(),
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      _SectionTitle(
                        context.tr('Pengguna & Teman', 'Users & Friends'),
                      ),
                      StreamBuilder<List<PublicProfile>>(
                        stream: _chatService.watchOtherProfiles(),
                        builder: (_, snap) {
                          final list = (snap.data ?? const <PublicProfile>[])
                              .where(
                                (u) =>
                                    q.isEmpty ||
                                    u.name.toLowerCase().contains(q),
                              )
                              .toList();
                          if (list.isEmpty) {
                            return _EmptyLine(
                              context.tr(
                                'Belum ada pengguna lain yang cocok.',
                                'No matching users.',
                              ),
                            );
                          }
                          return Column(
                            children: list
                                .map(
                                  (u) => Card(
                                    margin: const EdgeInsets.only(bottom: 8),
                                    child: ListTile(
                                      leading: BantuKitaAvatar(
                                        name: u.name,
                                        photoBase64: u.photoBase64,
                                        fallbackIcon: u.isOrphanage
                                            ? Icons.home_work_rounded
                                            : Icons.person_rounded,
                                        size: 44,
                                      ),
                                      title: Text(
                                        u.name,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      subtitle: Text(
                                        u.isOrphanage
                                            ? context.tr(
                                                'Panti Asuhan',
                                                'Orphanage',
                                              )
                                            : context.tr(
                                                'Donatur / Relawan',
                                                'Donor / Volunteer',
                                              ),
                                      ),
                                      trailing: const Icon(
                                        Icons.chat_bubble_outline_rounded,
                                        color: AppTheme.deepBlue,
                                      ),
                                      onTap: () => _startDirectChat(
                                        otherUid: u.uid,
                                        otherName: u.name,
                                      ),
                                    ),
                                  ),
                                )
                                .toList(),
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      _SectionTitle(context.tr('Komunitas', 'Communities')),
                      StreamBuilder<List<ChatRoom>>(
                        stream: _chatService.watchCommunityChats(),
                        builder: (_, snap) {
                          final list = (snap.data ?? const <ChatRoom>[])
                              .where(
                                (c) =>
                                    q.isEmpty ||
                                    c.title.toLowerCase().contains(q),
                              )
                              .toList();
                          if (list.isEmpty) {
                            return _EmptyLine(
                              context.tr(
                                'Belum ada komunitas yang tersedia.',
                                'No communities available.',
                              ),
                            );
                          }
                          return Column(
                            children: list
                                .map(
                                  (c) => Card(
                                    margin: const EdgeInsets.only(bottom: 8),
                                    child: ListTile(
                                      leading: BantuKitaAvatar(
                                        name: c.title,
                                        fallbackIcon: Icons.groups_rounded,
                                        size: 44,
                                      ),
                                      title: Text(
                                        c.title,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      subtitle: Text(
                                        '${c.members.length} ${context.tr('anggota', 'members')}',
                                      ),
                                      trailing: const Icon(
                                        Icons.chevron_right_rounded,
                                      ),
                                      onTap: () => Navigator.pushReplacementNamed(
                                        context,
                                        '/chat-detail',
                                        arguments: c,
                                      ),
                                    ),
                                  ),
                                )
                                .toList(),
                          );
                        },
                      ),
                    ],
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: context.colors.textSecondary,
        ),
      ),
    );
  }
}

class _EmptyLine extends StatelessWidget {
  final String text;
  const _EmptyLine(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: TextStyle(fontSize: 12, color: context.colors.textSecondary),
      ),
    );
  }
}
