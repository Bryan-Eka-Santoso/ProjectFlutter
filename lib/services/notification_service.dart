import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/notification_item.dart';

/// Fungsi kontrak untuk anggota tim (Matthew saat donasi `paid`, Gilbert saat dana dicairkan).
Future<void> createNotification({
  required String userId,
  required String type,
  required String title,
  required String body,
  FirebaseFirestore? db,
}) {
  return NotificationService.createNotification(
    userId: userId,
    type: type,
    title: title,
    body: body,
    db: db,
  );
}

/// Layanan Firestore untuk koleksi `notifications/{id}` (milik Bryan).
class NotificationService {
  NotificationService({FirebaseFirestore? db, FirebaseAuth? auth})
    : _db = db ?? FirebaseFirestore.instance,
      _auth = auth ?? FirebaseAuth.instance;

  final FirebaseFirestore _db;
  final FirebaseAuth _auth;

  String? get currentUid => _auth.currentUser?.uid;

  CollectionReference<Map<String, dynamic>> get _col =>
      _db.collection('notifications');

  /// Buat dokumen notifikasi baru sesuai `firestore.rules` (`read: false`).
  static Future<void> createNotification({
    required String userId,
    required String type,
    required String title,
    required String body,
    FirebaseFirestore? db,
  }) async {
    if (userId.trim().isEmpty || title.trim().isEmpty || body.trim().isEmpty) {
      throw ArgumentError('userId, title, dan body wajib diisi.');
    }
    final firestore = db ?? FirebaseFirestore.instance;
    await firestore.collection('notifications').add({
      'userId': userId.trim(),
      'type': type.trim().isEmpty ? 'info' : type.trim(),
      'title': title.trim(),
      'body': body.trim(),
      'read': false,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  /// Stream semua notifikasi milik user aktif, diurutkan terbaru di atas.
  Stream<List<NotificationItem>> watchNotifications() {
    final uid = currentUid;
    if (uid == null) return Stream.value(const []);
    return _col.where('userId', isEqualTo: uid).snapshots().map((snap) {
      final list = snap.docs.map(NotificationItem.fromDoc).toList();
      list.sort(
        (a, b) => (b.createdAt ?? DateTime(0)).compareTo(
          a.createdAt ?? DateTime(0),
        ),
      );
      return list;
    });
  }

  /// Stream jumlah notifikasi yang belum dibaca milik user aktif.
  Stream<int> watchUnreadCount() {
    return watchNotifications().map(
      (list) => list.where((item) => !item.read).length,
    );
  }

  Future<void> markAsRead(String notificationId) {
    return _col.doc(notificationId).update({'read': true});
  }

  Future<void> markAllAsRead(List<NotificationItem> items) async {
    final unread = items.where((item) => !item.read).toList();
    if (unread.isEmpty) return;
    final batch = _db.batch();
    for (final item in unread.take(400)) {
      batch.update(_col.doc(item.id), {'read': true});
    }
    await batch.commit();
  }

  Future<void> deleteNotification(String notificationId) {
    return _col.doc(notificationId).delete();
  }
}
