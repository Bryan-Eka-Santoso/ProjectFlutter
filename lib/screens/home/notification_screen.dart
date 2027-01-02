import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../features/bryan/demo/demo_repository.dart';
import '../../features/bryan/demo/screens/demo_notifications_view.dart';
import '../../features/bryan/notifications/notification_prefs.dart';
import '../../l10n/app_language.dart';
import '../../models/notification_item.dart';
import '../../providers/auth_provider.dart';
import '../../services/notification_service.dart';
import '../../theme/app_theme.dart';

/// Notification Center lengkap dengan pengelompokan Hari Ini / Kemarin / Lebih Lama,
/// filter kategori, deep linking, mark as read, delete, dan link preferensi.
class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final _service = NotificationService();
  late Stream<List<NotificationItem>> _stream;
  String? _lastUid;
  String _selectedCategory = 'all';

  @override
  void initState() {
    super.initState();
    _stream = _service.watchNotifications();
  }

  void _showError(Object error) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            context.tr('Gagal memproses: $error', 'Action failed: $error'),
          ),
        ),
      );
  }

  Future<void> _markAllRead(List<NotificationItem> items) async {
    try {
      await _service.markAllAsRead(items);
    } catch (e) {
      _showError(e);
    }
  }

  void _handleDeepLink(NotificationItem item) {
    final cat = notificationCategory(item.type);
    if (cat == 'reminders') {
      Navigator.pushNamed(context, '/reminders');
    } else if (cat == 'friends') {
      Navigator.pushNamed(context, '/friends');
    } else if (cat == 'communities') {
      Navigator.pushNamed(context, '/communities');
    } else if (cat == 'gamification') {
      Navigator.pushNamed(context, '/achievements');
    } else if (cat == 'messaging') {
      Navigator.pushNamed(context, '/new-message');
    } else if (item.type == 'urgent_need') {
      Navigator.pushNamed(context, '/nearby');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (DemoRepository.instance.demoMode) {
      return const DemoNotificationsView();
    }
    final uid = context.watch<AuthProvider>().uid;
    if (uid != _lastUid) {
      _lastUid = uid;
      _stream = _service.watchNotifications();
    }

    final categories = [
      ('all', context.tr('Semua', 'All')),
      ('reminders', context.tr('Pengingat', 'Reminders')),
      ('donations', context.tr('Donasi', 'Donations')),
      ('messaging', context.tr('Pesan', 'Messages')),
      ('friends', context.tr('Teman', 'Friends')),
      ('communities', context.tr('Komunitas', 'Communities')),
      ('gamification', context.tr('Pencapaian', 'Achievements')),
      ('system', context.tr('Sistem', 'System')),
    ];

    return DefaultTabController(
      length: 2,
      child: StreamBuilder<List<NotificationItem>>(
        stream: _stream,
        builder: (context, snap) {
          final all = snap.data ?? const <NotificationItem>[];
          final hasUnread = all.any((n) => !n.read);

          final filtered = _selectedCategory == 'all'
              ? all
              : all
                    .where(
                      (n) => notificationCategory(n.type) == _selectedCategory,
                    )
                    .toList();

          final updates = filtered.where((n) => !n.isAnnouncement).toList();
          final announcements = filtered
              .where((n) => n.isAnnouncement)
              .toList();

          return Scaffold(
            appBar: AppBar(
              title: Text(context.tr('Notifikasi', 'Notifications')),
              actions: [
                if (hasUnread)
                  TextButton(
                    onPressed: () => _markAllRead(all),
                    child: Text(
                      context.tr('Tandai dibaca', 'Mark read'),
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                IconButton(
                  tooltip: context.tr(
                    'Preferensi Notifikasi',
                    'Notification Preferences',
                  ),
                  onPressed: () =>
                      Navigator.pushNamed(context, '/notification-prefs'),
                  icon: const Icon(Icons.tune_rounded),
                ),
              ],
              bottom: TabBar(
                labelColor: AppTheme.deepBlue,
                indicatorColor: AppTheme.deepBlue,
                tabs: [
                  Tab(text: context.tr('Pemberitahuan', 'Updates')),
                  Tab(text: context.tr('Pengumuman', 'Announcements')),
                ],
              ),
            ),
            body: uid == null
                ? Center(
                    child: Text(
                      context.tr(
                        'Silakan login untuk melihat notifikasi.',
                        'Please sign in to view notifications.',
                      ),
                      style: TextStyle(color: context.colors.textSecondary),
                    ),
                  )
                : Column(
                    children: [
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
                        child: Row(
                          children: categories.map((cat) {
                            final selected = _selectedCategory == cat.$1;
                            return Padding(
                              padding: const EdgeInsets.only(right: 6),
                              child: ChoiceChip(
                                label: Text(
                                  cat.$2,
                                  style: const TextStyle(fontSize: 12),
                                ),
                                selected: selected,
                                selectedColor: context.colors.softBlue,
                                onSelected: (_) =>
                                    setState(() => _selectedCategory = cat.$1),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                      Expanded(
                        child: snap.hasError
                            ? Center(
                                child: Padding(
                                  padding: const EdgeInsets.all(24),
                                  child: Text(
                                    context.tr(
                                      'Gagal memuat notifikasi: ${snap.error}',
                                      'Failed to load notifications: ${snap.error}',
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              )
                            : snap.connectionState == ConnectionState.waiting &&
                                  !snap.hasData
                            ? const Center(child: CircularProgressIndicator())
                            : TabBarView(
                                children: [
                                  _GroupedNotificationList(
                                    items: updates,
                                    service: _service,
                                    emptyText: context.tr(
                                      'Belum ada pemberitahuan.',
                                      'No updates yet.',
                                    ),
                                    onError: _showError,
                                    onTapItem: _handleDeepLink,
                                  ),
                                  _GroupedNotificationList(
                                    items: announcements,
                                    service: _service,
                                    emptyText: context.tr(
                                      'Belum ada pengumuman.',
                                      'No announcements yet.',
                                    ),
                                    onError: _showError,
                                    onTapItem: _handleDeepLink,
                                  ),
                                ],
                              ),
                      ),
                    ],
                  ),
          );
        },
      ),
    );
  }
}

class _GroupedNotificationList extends StatelessWidget {
  final List<NotificationItem> items;
  final NotificationService service;
  final String emptyText;
  final ValueChanged<Object> onError;
  final ValueChanged<NotificationItem> onTapItem;

  const _GroupedNotificationList({
    required this.items,
    required this.service,
    required this.emptyText,
    required this.onError,
    required this.onTapItem,
  });

  ({IconData icon, Color color}) _styleFor(String type) {
    final cat = notificationCategory(type);
    return switch (cat) {
      'reminders' => (icon: Icons.alarm_rounded, color: AppTheme.deepBlue),
      'donations' => (
        icon: Icons.volunteer_activism_rounded,
        color: AppTheme.success,
      ),
      'messaging' => (icon: Icons.chat_rounded, color: AppTheme.deepBlue),
      'friends' => (icon: Icons.person_add_rounded, color: AppTheme.deepBlue),
      'communities' => (icon: Icons.groups_rounded, color: AppTheme.warning),
      'gamification' => (
        icon: Icons.emoji_events_rounded,
        color: AppTheme.warning,
      ),
      _ => (icon: Icons.campaign_rounded, color: AppTheme.deepBlue),
    };
  }

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.notifications_none_rounded,
                size: 52,
                color: context.colors.textSecondary,
              ),
              const SizedBox(height: 12),
              Text(
                emptyText,
                style: TextStyle(color: context.colors.textSecondary),
              ),
            ],
          ),
        ),
      );
    }

    final grouped = <String, List<NotificationItem>>{};
    for (final item in items) {
      final label = notificationDateGroup(
        item.createdAt,
        isEnglish: context.isEnglish,
      );
      grouped.putIfAbsent(label, () => []).add(item);
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
      children: grouped.entries.expand((entry) {
        return [
          Padding(
            padding: const EdgeInsets.only(top: 6, bottom: 8),
            child: Text(
              entry.key,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: context.colors.textSecondary,
              ),
            ),
          ),
          ...entry.value.map((item) {
            final style = _styleFor(item.type);
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Dismissible(
                key: ValueKey(item.id),
                direction: DismissDirection.endToStart,
                background: Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.9),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.delete_outline_rounded,
                    color: Colors.white,
                  ),
                ),
                onDismissed: (_) async {
                  try {
                    await service.deleteNotification(item.id);
                  } catch (e) {
                    onError(e);
                  }
                },
                child: Card(
                  color: item.read
                      ? context.colors.surface
                      : context.colors.softBlue.withValues(alpha: 0.65),
                  child: ListTile(
                    onTap: () async {
                      if (!item.read) {
                        try {
                          await service.markAsRead(item.id);
                        } catch (e) {
                          onError(e);
                        }
                      }
                      onTapItem(item);
                    },
                    contentPadding: const EdgeInsets.all(14),
                    leading: CircleAvatar(
                      backgroundColor: style.color.withValues(alpha: 0.14),
                      child: Icon(style.icon, color: style.color),
                    ),
                    title: Row(
                      children: [
                        Expanded(
                          child: Text(
                            item.title,
                            style: TextStyle(
                              fontWeight: item.read
                                  ? FontWeight.w600
                                  : FontWeight.w800,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        if (!item.read)
                          Container(
                            width: 8,
                            height: 8,
                            margin: const EdgeInsets.only(left: 6),
                            decoration: const BoxDecoration(
                              color: AppTheme.deepBlue,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.body, style: const TextStyle(fontSize: 13)),
                          const SizedBox(height: 6),
                          Text(
                            formatRelativeTime(
                              item.createdAt,
                              isEnglish: context.isEnglish,
                            ),
                            style: TextStyle(
                              fontSize: 11,
                              color: context.colors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),
        ];
      }).toList(),
    );
  }
}
