import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' show FirebaseAuth;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../l10n/app_language.dart';
import '../../../providers/auth_provider.dart';
import '../../../theme/app_theme.dart';
import '../shared/bryan_widgets.dart';

/// Preferensi notifikasi tambahan khusus Bryan (`user_notification_prefs/{uid}`).
/// Tidak mengubah `users/{uid}.settings` milik Vincent.
class NotificationPrefs {
  final bool messaging;
  final bool friends;
  final bool communities;
  final bool donations;
  final bool gamification;
  final bool announcements;
  final bool reminders;

  const NotificationPrefs({
    this.messaging = true,
    this.friends = true,
    this.communities = true,
    this.donations = true,
    this.gamification = true,
    this.announcements = true,
    this.reminders = true,
  });

  factory NotificationPrefs.fromDoc(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final d = doc.data() ?? const <String, dynamic>{};
    return NotificationPrefs(
      messaging: d['messaging'] != false,
      friends: d['friends'] != false,
      communities: d['communities'] != false,
      donations: d['donations'] != false,
      gamification: d['gamification'] != false,
      announcements: d['announcements'] != false,
      reminders: d['reminders'] != false,
    );
  }

  Map<String, dynamic> toMap() => {
    'messaging': messaging,
    'friends': friends,
    'communities': communities,
    'donations': donations,
    'gamification': gamification,
    'announcements': announcements,
    'reminders': reminders,
    'updatedAt': FieldValue.serverTimestamp(),
  };

  NotificationPrefs copyWith({
    bool? messaging,
    bool? friends,
    bool? communities,
    bool? donations,
    bool? gamification,
    bool? announcements,
    bool? reminders,
  }) => NotificationPrefs(
    messaging: messaging ?? this.messaging,
    friends: friends ?? this.friends,
    communities: communities ?? this.communities,
    donations: donations ?? this.donations,
    gamification: gamification ?? this.gamification,
    announcements: announcements ?? this.announcements,
    reminders: reminders ?? this.reminders,
  );
}

class NotificationPrefsService {
  NotificationPrefsService({FirebaseFirestore? db, FirebaseAuth? auth})
    : _db = db ?? FirebaseFirestore.instance,
      _auth = auth ?? FirebaseAuth.instance;

  final FirebaseFirestore _db;
  final FirebaseAuth _auth;

  String? get currentUid => _auth.currentUser?.uid;

  Stream<NotificationPrefs> watchMyPrefs() {
    final uid = currentUid;
    if (uid == null) return Stream.value(const NotificationPrefs());
    return _db
        .collection('user_notification_prefs')
        .doc(uid)
        .snapshots()
        .map(
          (doc) => doc.exists
              ? NotificationPrefs.fromDoc(doc)
              : const NotificationPrefs(),
        );
  }

  Future<void> saveMyPrefs(NotificationPrefs prefs) async {
    final uid = currentUid;
    if (uid == null) throw StateError('Silakan login terlebih dahulu.');
    await _db
        .collection('user_notification_prefs')
        .doc(uid)
        .set(prefs.toMap(), SetOptions(merge: true));
  }
}

/// Layar Pengaturan Notifikasi Bryan (`/notification-prefs`).
class NotificationPrefsScreen extends StatelessWidget {
  const NotificationPrefsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final service = NotificationPrefsService();
    final uid = context.watch<AuthProvider>().uid;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          context.tr('Preferensi Notifikasi', 'Notification Preferences'),
        ),
      ),
      body: uid == null
          ? Center(
              child: Text(
                context.tr('Silakan login terlebih dahulu.', 'Please sign in.'),
              ),
            )
          : StreamBuilder<NotificationPrefs>(
              stream: service.watchMyPrefs(),
              builder: (context, snap) {
                final rulesBlocked =
                    snap.hasError && isPermissionDenied(snap.error!);
                final prefs = snap.data ?? const NotificationPrefs();

                Future<void> update(NotificationPrefs next) async {
                  try {
                    await service.saveMyPrefs(next);
                  } catch (e) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            isPermissionDenied(e)
                                ? context.tr(
                                    'Menunggu deploy patch rules user_notification_prefs.',
                                    'Awaiting user_notification_prefs rules deploy.',
                                  )
                                : '$e',
                          ),
                        ),
                      );
                    }
                  }
                }

                return ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    if (rulesBlocked)
                      const Padding(
                        padding: EdgeInsets.only(bottom: 12),
                        child: RulesPendingBanner(
                          collectionLabel: 'user_notification_prefs',
                        ),
                      ),
                    Card(
                      child: Column(
                        children: [
                          SwitchListTile(
                            title: Text(context.tr('Pesan', 'Messaging')),
                            subtitle: Text(
                              context.tr(
                                'Pesan masuk, mention, & reaksi',
                                'New messages, mentions, & reactions',
                              ),
                            ),
                            value: prefs.messaging,
                            onChanged: (v) =>
                                update(prefs.copyWith(messaging: v)),
                          ),
                          const Divider(height: 1),
                          SwitchListTile(
                            title: Text(context.tr('Pertemanan', 'Friends')),
                            subtitle: Text(
                              context.tr(
                                'Permintaan & persetujuan teman',
                                'Friend requests & acceptances',
                              ),
                            ),
                            value: prefs.friends,
                            onChanged: (v) =>
                                update(prefs.copyWith(friends: v)),
                          ),
                          const Divider(height: 1),
                          SwitchListTile(
                            title: Text(context.tr('Komunitas', 'Communities')),
                            subtitle: Text(
                              context.tr(
                                'Pengumuman grup & perubahan peran',
                                'Group announcements & role updates',
                              ),
                            ),
                            value: prefs.communities,
                            onChanged: (v) =>
                                update(prefs.copyWith(communities: v)),
                          ),
                          const Divider(height: 1),
                          SwitchListTile(
                            title: Text(context.tr('Donasi', 'Donations')),
                            subtitle: Text(
                              context.tr(
                                'Status donasi, laporan, & kebutuhan mendesak',
                                'Donation status, reports, & urgent needs',
                              ),
                            ),
                            value: prefs.donations,
                            onChanged: (v) =>
                                update(prefs.copyWith(donations: v)),
                          ),
                          const Divider(height: 1),
                          SwitchListTile(
                            title: Text(
                              context.tr(
                                'Pencapaian & Streak',
                                'Achievements & Streaks',
                              ),
                            ),
                            value: prefs.gamification,
                            onChanged: (v) =>
                                update(prefs.copyWith(gamification: v)),
                          ),
                          const Divider(height: 1),
                          SwitchListTile(
                            title: Text(
                              context.tr(
                                'Pengingat Donasi',
                                'Donation Reminders',
                              ),
                            ),
                            value: prefs.reminders,
                            onChanged: (v) =>
                                update(prefs.copyWith(reminders: v)),
                          ),
                          const Divider(height: 1),
                          SwitchListTile(
                            title: Text(
                              context.tr(
                                'Pengumuman Sistem',
                                'System Announcements',
                              ),
                            ),
                            value: prefs.announcements,
                            onChanged: (v) =>
                                update(prefs.copyWith(announcements: v)),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Card(
                      child: ListTile(
                        leading: const Icon(
                          Icons.notifications_active_outlined,
                          color: AppTheme.deepBlue,
                        ),
                        title: Text(
                          context.tr(
                            'Push Notification (FCM)',
                            'Push Notifications (FCM)',
                          ),
                        ),
                        subtitle: Text(
                          context.tr(
                            'Pengiriman push server-side membutuhkan Cloud Functions (paket Blaze). Saat ini notifikasi in-app realtime aktif di paket Spark.',
                            'Server-side push dispatch requires Cloud Functions (Blaze plan). Realtime in-app notifications are active on Spark.',
                          ),
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
    );
  }
}

/// Pengelompokan notifikasi: Hari Ini / Kemarin / Lebih Lama.
String notificationDateGroup(DateTime? date, {DateTime? now, bool isEnglish = false}) {
  if (date == null) return isEnglish ? 'Today' : 'Hari Ini';
  final ref = now ?? DateTime.now();
  final today = DateTime(ref.year, ref.month, ref.day);
  final day = DateTime(date.year, date.month, date.day);
  final diff = today.difference(day).inDays;
  if (diff <= 0) return isEnglish ? 'Today' : 'Hari Ini';
  if (diff == 1) return isEnglish ? 'Yesterday' : 'Kemarin';
  return isEnglish ? 'Older' : 'Lebih Lama';
}

/// Pemetaan tipe notifikasi ke kategori filter Notification Center.
String notificationCategory(String type) {
  if (type.contains('reminder')) return 'reminders';
  if (type.contains('message') ||
      type.contains('chat') ||
      type.contains('mention') ||
      type.contains('reaction')) {
    return 'messaging';
  }
  if (type.contains('friend')) return 'friends';
  if (type.contains('community')) return 'communities';
  if (type.contains('donation') ||
      type.contains('disbursement') ||
      type.contains('need') ||
      type.contains('campaign')) {
    return 'donations';
  }
  if (type.contains('achievement') ||
      type.contains('level') ||
      type.contains('streak') ||
      type.contains('xp')) {
    return 'gamification';
  }
  return 'system';
}
