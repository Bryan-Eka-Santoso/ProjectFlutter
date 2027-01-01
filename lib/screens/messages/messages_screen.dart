import 'package:flutter/material.dart';
import '../../l10n/app_language.dart';
import '../../data/dummy_data.dart';
import '../../theme/app_theme.dart';

/// Menggantikan PESAN, KOMUNITAS, CARIPENGGUNAATAUPESAN, dan CARIKOMUNITASATAUPESAN.
class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key});

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  String _query = '';

  List<ChatThread> _filter(List<ChatThread> list) {
    if (_query.trim().isEmpty) return list;
    final q = _query.toLowerCase();
    return list
        .where(
          (item) =>
              item.title.toLowerCase().contains(q) ||
              item.lastMessage.toLowerCase().contains(q),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(context.tr('Pesan & Komunitas', 'Messages & Community')),
          bottom: TabBar(
            labelColor: AppTheme.deepBlue,
            indicatorColor: AppTheme.deepBlue,
            tabs: [
              Tab(text: context.tr('Pesan', 'Messages')),
              Tab(text: context.tr('Komunitas', 'Community')),
            ],
          ),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: TextField(
                onChanged: (val) => setState(() => _query = val),
                decoration: InputDecoration(
                  hintText: context.tr('Cari pengguna, komunitas, atau pesan...', 'Search users, communities, or messages...'),
                  prefixIcon: Icon(Icons.search_rounded),
                ),
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _ChatList(threads: _filter(DummyData.directChats)),
                  _ChatList(threads: _filter(DummyData.communityChats)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChatList extends StatelessWidget {
  final List<ChatThread> threads;

  const _ChatList({required this.threads});

  @override
  Widget build(BuildContext context) {
    if (threads.isEmpty) {
      return Center(
        child: Text(
          context.tr('Tidak ada percakapan yang cocok.', 'No matching conversations.'),
          style: TextStyle(color: context.colors.textSecondary),
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: threads.length,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final thread = threads[index];
        return Card(
          child: ListTile(
            onTap: () => Navigator.pushNamed(
              context,
              '/chat-detail',
              arguments: thread,
            ),
            leading: CircleAvatar(
              backgroundColor: context.colors.softBlue,
              child: Icon(
                thread.isCommunity
                    ? Icons.groups_rounded
                    : Icons.person_rounded,
                color: AppTheme.deepBlue,
              ),
            ),
            title: Text(
              thread.title,
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
            ),
            subtitle: Text(
              thread.lastMessage,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  thread.time,
                  style: TextStyle(
                    fontSize: 11,
                    color: context.colors.textSecondary,
                  ),
                ),
                if (thread.unreadCount > 0) ...[
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.deepBlue,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${thread.unreadCount}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
