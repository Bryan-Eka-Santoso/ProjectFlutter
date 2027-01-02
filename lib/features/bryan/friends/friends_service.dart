import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../services/notification_service.dart';
import 'friends_models.dart';

/// Service Firestore untuk Sistem Pertemanan (`friendships`, `user_blocks`).
class FriendsService {
  FriendsService({FirebaseFirestore? db, FirebaseAuth? auth})
    : _db = db ?? FirebaseFirestore.instance,
      _auth = auth ?? FirebaseAuth.instance;

  final FirebaseFirestore _db;
  final FirebaseAuth _auth;

  String? get currentUid => _auth.currentUser?.uid;

  String _requireUid() {
    final uid = currentUid;
    if (uid == null) throw StateError('Silakan login terlebih dahulu.');
    return uid;
  }

  CollectionReference<Map<String, dynamic>> get _friendships =>
      _db.collection('friendships');

  CollectionReference<Map<String, dynamic>> get _blocks =>
      _db.collection('user_blocks');

  Stream<List<FriendshipRecord>> watchMyFriendships() {
    final uid = currentUid;
    if (uid == null) return Stream.value(const []);
    return _friendships
        .where('users', arrayContains: uid)
        .snapshots()
        .map((snap) => snap.docs.map(FriendshipRecord.fromDoc).toList());
  }

  Stream<List<BlockRecord>> watchMyBlocks() {
    final uid = currentUid;
    if (uid == null) return Stream.value(const []);
    return _blocks
        .where('blockerId', isEqualTo: uid)
        .snapshots()
        .map((snap) => snap.docs.map(BlockRecord.fromDoc).toList());
  }

  Future<void> sendFriendRequest({
    required String targetUid,
    String myName = 'Seseorang',
  }) async {
    final uid = _requireUid();
    if (targetUid.isEmpty || targetUid == uid) {
      throw ArgumentError('Tidak dapat menambahkan diri sendiri.');
    }
    final id = FriendshipRecord.canonicalId(uid, targetUid);
    final users = [uid, targetUid]..sort();
    await _friendships.doc(id).set({
      'users': users,
      'requesterId': uid,
      'status': 'pending',
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
    try {
      await NotificationService.createNotification(
        userId: targetUid,
        type: 'friend_request',
        title: 'Permintaan Pertemanan Baru',
        body: '$myName ingin berteman denganmu di Bantu Kita.',
        db: _db,
      );
    } catch (_) {}
  }

  Future<void> acceptRequest({
    required FriendshipRecord record,
    String myName = 'Seseorang',
  }) async {
    final uid = _requireUid();
    await _friendships.doc(record.id).update({
      'status': 'accepted',
      'updatedAt': FieldValue.serverTimestamp(),
    });
    final other = record.otherUserId(uid);
    if (other != null) {
      try {
        await NotificationService.createNotification(
          userId: other,
          type: 'friend_accepted',
          title: 'Permintaan Pertemanan Diterima',
          body: '$myName menerima permintaan pertemananmu.',
          db: _db,
        );
      } catch (_) {}
    }
  }

  Future<void> removeOrCancelFriendship(String friendshipId) async {
    _requireUid();
    await _friendships.doc(friendshipId).delete();
  }

  Future<void> blockUser(String targetUid) async {
    final uid = _requireUid();
    if (targetUid.isEmpty || targetUid == uid) {
      throw ArgumentError('Tidak dapat memblokir diri sendiri.');
    }
    final blockId = BlockRecord.canonicalId(uid, targetUid);
    final friendshipId = FriendshipRecord.canonicalId(uid, targetUid);
    final batch = _db.batch()
      ..set(_blocks.doc(blockId), {
        'blockerId': uid,
        'blockedId': targetUid,
        'createdAt': FieldValue.serverTimestamp(),
      })
      ..delete(_friendships.doc(friendshipId));
    await batch.commit();
  }

  Future<void> unblockUser(String targetUid) async {
    final uid = _requireUid();
    await _blocks.doc(BlockRecord.canonicalId(uid, targetUid)).delete();
  }
}
