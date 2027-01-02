import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'social_profile_models.dart';

/// Mengelola koleksi tambahan `user_social_profiles/{uid}` milik Bryan.
///
/// Tidak mengubah dokumen `users/{uid}` milik Vincent.
class SocialProfileService {
  SocialProfileService({FirebaseFirestore? db, FirebaseAuth? auth})
    : _db = db ?? FirebaseFirestore.instance,
      _auth = auth ?? FirebaseAuth.instance;

  final FirebaseFirestore _db;
  final FirebaseAuth _auth;

  String? get currentUid => _auth.currentUser?.uid;

  CollectionReference<Map<String, dynamic>> get _col =>
      _db.collection('user_social_profiles');

  Stream<SocialProfile> watchProfile(String uid) {
    if (uid.isEmpty || currentUid == null) {
      return Stream.value(SocialProfile(uid: uid));
    }
    return _col
        .doc(uid)
        .snapshots()
        .map((doc) => doc.exists ? SocialProfile.fromDoc(doc) : SocialProfile(uid: uid));
  }

  Stream<List<SocialProfile>> watchAllPublic() {
    if (currentUid == null) return Stream.value(const []);
    return _col
        .where('isPublic', isEqualTo: true)
        .snapshots()
        .map((snap) => snap.docs.map(SocialProfile.fromDoc).toList());
  }

  Future<void> saveMyProfile(SocialProfile profile) async {
    final uid = currentUid;
    if (uid == null) throw StateError('Silakan login terlebih dahulu.');
    await _col.doc(uid).set(profile.toMap(), SetOptions(merge: true));
  }

  Future<void> touchLastActive() async {
    final uid = currentUid;
    if (uid == null) return;
    try {
      await _col.doc(uid).set({
        'lastActiveAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    } catch (_) {
      // Abaikan jika rules belum di-deploy.
    }
  }

  Future<void> toggleChatFlag({
    required String field, // pinnedChatIds | archivedChatIds | mutedChatIds
    required String chatId,
    required bool enabled,
  }) async {
    final uid = currentUid;
    if (uid == null) return;
    await _col.doc(uid).set({
      field: enabled
          ? FieldValue.arrayUnion([chatId])
          : FieldValue.arrayRemove([chatId]),
      'lastActiveAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }
}
