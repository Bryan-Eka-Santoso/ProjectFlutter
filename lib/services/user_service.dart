import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/app_user.dart';

/// Akses koleksi `users` (data pribadi) dan `profiles` (data publik).
class UserService {
  UserService({FirebaseFirestore? db}) : _db = db ?? FirebaseFirestore.instance;

  final FirebaseFirestore _db;

  DocumentReference<Map<String, dynamic>> _userRef(String uid) =>
      _db.collection('users').doc(uid);

  DocumentReference<Map<String, dynamic>> _profileRef(String uid) =>
      _db.collection('profiles').doc(uid);

  Stream<AppUser?> watchUser(String uid) {
    return _userRef(
      uid,
    ).snapshots().map((doc) => doc.exists ? AppUser.fromDoc(doc) : null);
  }

  Future<AppUser?> getUser(String uid) async {
    final doc = await _userRef(uid).get();
    return doc.exists ? AppUser.fromDoc(doc) : null;
  }

  Future<void> createUser(AppUser user) {
    final batch = _db.batch()
      ..set(_userRef(user.uid), user.toNewDocMap())
      ..set(_profileRef(user.uid), user.toProfileMap());
    return batch.commit();
  }

  Future<void> updateProfile(
    String uid, {
    required String name,
    required String phone,
    required String nik,
  }) {
    final batch = _db.batch()
      ..update(_userRef(uid), {'name': name, 'phone': phone, 'nik': nik})
      ..set(_profileRef(uid), {
        'name': name,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    return batch.commit();
  }

  Future<void> updatePhoto(String uid, String photoBase64) {
    final batch = _db.batch()
      ..update(_userRef(uid), {'photoBase64': photoBase64})
      ..set(_profileRef(uid), {
        'photoBase64': photoBase64,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    return batch.commit();
  }

  Future<void> updateRole(String uid, UserRole role) {
    final batch = _db.batch()
      ..update(_userRef(uid), {'role': role.name})
      ..set(_profileRef(uid), {
        'role': role.name,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    return batch.commit();
  }

  Future<void> updateSettings(String uid, UserSettings settings) {
    return _userRef(uid).update({'settings': settings.toMap()});
  }
}
