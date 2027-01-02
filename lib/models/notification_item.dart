import 'package:cloud_firestore/cloud_firestore.dart';

/// Model notifikasi in-app dari koleksi `notifications/{id}`.
class NotificationItem {
  final String id;
  final String userId;

  /// Tipe: `donation_success`, `disbursement`, `urgent_need`, `chat`, `announcement`, dll.
  final String type;
  final String title;
  final String body;
  final bool read;
  final DateTime? createdAt;

  const NotificationItem({
    required this.id,
    required this.userId,
    required this.type,
    required this.title,
    required this.body,
    required this.read,
    this.createdAt,
  });

  bool get isAnnouncement => type == 'announcement';

  factory NotificationItem.fromDoc(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data() ?? const <String, dynamic>{};
    final rawCreated = data['createdAt'];
    return NotificationItem(
      id: doc.id,
      userId: data['userId'] as String? ?? '',
      type: data['type'] as String? ?? 'info',
      title: data['title'] as String? ?? '',
      body: data['body'] as String? ?? '',
      read: data['read'] == true,
      createdAt: rawCreated is Timestamp ? rawCreated.toDate() : null,
    );
  }
}

/// Format waktu relatif untuk daftar notifikasi.
String formatRelativeTime(
  DateTime? date, {
  DateTime? now,
  bool isEnglish = false,
}) {
  if (date == null) return isEnglish ? 'Just now' : 'Baru saja';
  final ref = now ?? DateTime.now();
  final diff = ref.difference(date);

  if (diff.inSeconds < 60) return isEnglish ? 'Just now' : 'Baru saja';
  if (diff.inMinutes < 60) {
    return isEnglish
        ? '${diff.inMinutes}m ago'
        : '${diff.inMinutes} menit lalu';
  }
  if (diff.inHours < 24) {
    return isEnglish ? '${diff.inHours}h ago' : '${diff.inHours} jam lalu';
  }
  if (diff.inDays == 1) return isEnglish ? 'Yesterday' : 'Kemarin';
  if (diff.inDays < 7) {
    return isEnglish ? '${diff.inDays}d ago' : '${diff.inDays} hari lalu';
  }
  final dd = date.day.toString().padLeft(2, '0');
  final mm = date.month.toString().padLeft(2, '0');
  return '$dd/$mm/${date.year}';
}
