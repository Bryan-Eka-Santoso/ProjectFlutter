import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/impact_summary.dart';

/// Menghitung dampak kebaikan user dari koleksi `donations` (milik Matthew).
class ImpactService {
  ImpactService({FirebaseFirestore? db, FirebaseAuth? auth})
    : _db = db ?? FirebaseFirestore.instance,
      _auth = auth ?? FirebaseAuth.instance;

  final FirebaseFirestore _db;
  final FirebaseAuth _auth;

  String? get currentUid => _auth.currentUser?.uid;

  /// Stream ringkasan dampak (hanya membaca donasi milik user sendiri).
  Stream<ImpactSummary> watchImpactSummary() {
    final uid = currentUid;
    if (uid == null) return Stream.value(ImpactSummary.empty());
    return _db
        .collection('donations')
        .where('userId', isEqualTo: uid)
        .snapshots()
        .map((snap) {
          final records = snap.docs.map(UserDonationRecord.fromDoc).toList();
          return ImpactSummary.fromDonations(records);
        });
  }
}
