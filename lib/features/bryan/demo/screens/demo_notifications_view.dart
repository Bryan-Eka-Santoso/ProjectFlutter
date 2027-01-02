import 'package:flutter/material.dart';
import '../../../../models/notification_item.dart' show formatRelativeTime;
import '../../../../theme/app_theme.dart';
import '../../notifications/notification_prefs.dart';
import '../demo_repository.dart';

/// Tampilan Notification Center interaktif dalam Demo Mode (10+ notifikasi).
class DemoNotificationsView extends StatefulWidget {
  const DemoNotificationsView({super.key});

  @override
  State<DemoNotificationsView> createState() => _DemoNotificationsViewState();
}

class _DemoNotificationsViewState extends State<DemoNotificationsView> {
  final _repo = DemoRepository.instance;
  String _category = 'all';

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
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cats = const [
      ('all', 'Semua'),
      ('reminders', 'Pengingat'),
      ('friends', 'Teman'),
      ('messaging', 'Pesan'),
      ('communities', 'Komunitas'),
      ('donations', 'Donasi'),
      ('gamification', 'Pencapaian'),
      ('system', 'Sistem'),
    ];
    final items = _repo.notifications.where((n) {
      if (_category == 'all') return true;
      return notificationCategory(n.type) == _category;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          '[DEMO] Notifikasi (${_repo.unreadNotificationsCount})',
        ),
        actions: [
          if (_repo.unreadNotificationsCount > 0)
            TextButton(
              onPressed: _repo.markAllNotificationsRead,
              child: const Text('Tandai dibaca', style: TextStyle(fontSize: 12)),
            ),
        ],
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
            child: Row(
              children: cats
                  .map(
                    (c) => Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: ChoiceChip(
                        label: Text(c.$2, style: const TextStyle(fontSize: 12)),
                        selected: _category == c.$1,
                        selectedColor: context.colors.softBlue,
                        onSelected: (_) => setState(() => _category = c.$1),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          Expanded(
            child: items.isEmpty
                ? const Center(child: Text('Belum ada notifikasi.'))
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (_, i) {
                      final n = items[i];
                      return Dismissible(
                        key: ValueKey(n.id),
                        direction: DismissDirection.endToStart,
                        onDismissed: (_) => _repo.deleteNotification(n.id),
                        background: Container(
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(
                            Icons.delete_outline_rounded,
                            color: Colors.white,
                          ),
                        ),
                        child: Card(
                          color: n.read
                              ? context.colors.surface
                              : context.colors.softBlue.withValues(alpha: 0.65),
                          child: ListTile(
                            onTap: () {
                              _repo.markNotificationRead(n.id);
                              final cat = notificationCategory(n.type);
                              if (cat == 'reminders') {
                                Navigator.pushNamed(context, '/reminders');
                              } else if (cat == 'friends') {
                                Navigator.pushNamed(context, '/friends');
                              } else if (cat == 'communities') {
                                Navigator.pushNamed(context, '/communities');
                              } else if (cat == 'gamification') {
                                Navigator.pushNamed(context, '/achievements');
                              }
                            },
                            leading: CircleAvatar(
                              backgroundColor: context.colors.softBlue,
                              child: Icon(
                                _iconFor(n.type),
                                color: AppTheme.deepBlue,
                              ),
                            ),
                            title: Text(
                              n.title,
                              style: TextStyle(
                                fontWeight: n.read
                                    ? FontWeight.w600
                                    : FontWeight.w800,
                                fontSize: 14,
                              ),
                            ),
                            subtitle: Text(
                              '${n.body}\n${formatRelativeTime(n.createdAt)}',
                              style: const TextStyle(fontSize: 12),
                            ),
                            isThreeLine: true,
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  IconData _iconFor(String type) => switch (notificationCategory(type)) {
    'reminders' => Icons.alarm_rounded,
    'friends' => Icons.person_add_rounded,
    'messaging' => Icons.chat_rounded,
    'communities' => Icons.groups_rounded,
    'donations' => Icons.volunteer_activism_rounded,
    'gamification' => Icons.emoji_events_rounded,
    _ => Icons.campaign_rounded,
  };
}
