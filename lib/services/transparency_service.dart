import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';
import '../models/orphanage.dart';
import 'firestore_photo_service.dart';

class TransparencyService {
  TransparencyService({FirebaseFirestore? db, FirebaseAuth? auth, this.demo = false})
      : _db = db ?? FirebaseFirestore.instance, _auth = auth ?? FirebaseAuth.instance;
  final FirebaseFirestore _db;
  final FirebaseAuth _auth;
  /// Separate simulation namespace (never writes a real campaign or payment).
  final bool demo;

  DocumentReference<Data> _demoRef(String id) {
    if (_auth.currentUser?.uid != id || id.isEmpty) {
      throw StateError('Data DEMO hanya untuk akun pengujian sendiri.');
    }
    return _db.collection('gilbert_transparency_demos').doc(id);
  }
  DocumentReference<Data> _campaignRef(String id) =>
    demo ? _demoRef(id) : _db.collection('campaigns').doc(id);
  CollectionReference<Data> _disbursements(String id) =>
    demo ? _demoRef(id).collection('disbursements') : _db.collection('disbursements');
  CollectionReference<Data> _reports(String id) =>
    demo ? _demoRef(id).collection('activity_reports') : _db.collection('activity_reports');

  Stream<List<CampaignSummary>> watchCampaigns() =>
    _db.collection('campaigns').snapshots().map((s) {
      final result = s.docs.map(CampaignSummary.fromDoc).toList();
      result.sort((a,b) => a.title.compareTo(b.title));
      return result;
    });

  /// Explicit, idempotent test data, isolated from Matthew's campaigns.
  Future<String> openDemo() async {
    if (!demo) throw StateError('Mode DEMO belum dipilih.');
    final uid = _auth.currentUser?.uid;
    if (uid == null) throw StateError('Silakan login.');
    final ref = _demoRef(uid);
    final userRef = _db.collection('users').doc(uid);
    await _db.runTransaction((tx) async {
      final user = await tx.get(userRef);
      final old = await tx.get(ref);
      if (user.data()?['role'] != 'orphanage') {
        throw StateError('Ubah mode akun menjadi Panti Asuhan untuk pengujian.');
      }
      if (!old.exists) {
        tx.set(ref, {'ownerUid': uid, 'organizerId': uid, 'isDemo': true,
          'title': '[DEMO] Transparansi Panti Asuhan',
          'organizerName': 'Pengujian Gilbert',
          'collected': 500000, 'target': 1000000, 'donorCount': 10,
          'createdAt': FieldValue.serverTimestamp()});
      } else if (old.data()?['ownerUid'] != uid || old.data()?['isDemo'] != true) {
        throw StateError('Dokumen DEMO tidak valid; tidak akan ditimpa.');
      }
    });
    return uid;
  }

  Stream<CampaignSummary?> watchCampaign(String id) => _campaignRef(id).snapshots().map((d) => d.exists ? CampaignSummary.fromDoc(d) : null);
  Stream<List<DisbursementRecord>> watchDisbursements(String id) =>
    _disbursements(id).where('campaignId', isEqualTo: id).snapshots().map((s) {
      final list = s.docs.map(DisbursementRecord.fromDoc).toList();
      list.sort((a,b) => (b.date ?? DateTime(0)).compareTo(a.date ?? DateTime(0)));
      return list;
    });
  Stream<List<ActivityReport>> watchReports(String id) =>
    _reports(id).where('campaignId', isEqualTo: id).snapshots().map((s) {
      final list = s.docs.map(ActivityReport.fromDoc).toList();
      list.sort((a,b) => (b.date ?? DateTime(0)).compareTo(a.date ?? DateTime(0)));
      return list;
    });
  /// Data publik untuk riwayat / doa, hanya donasi paid yang relevan.
  /// Untuk production, Matthew/Vincent sebaiknya menyediakan projection publik
  /// tanpa userId/paymentRef agar aturan tidak membuka dokumen donasi pribadi.
  Stream<List<PublicDonation>> watchPublicDonations(String campaignId) =>
    demo ? Stream.value(<PublicDonation>[]) : _db.collection('donations')
      .where('targetId', isEqualTo: campaignId)
      .where('targetType', isEqualTo: 'campaign')
      .where('status', isEqualTo: 'paid')
      .snapshots().asyncMap((snapshot) async {
        final cache = <String,String>{};
        final result = <PublicDonation>[];
        for (final doc in snapshot.docs) {
          final d = doc.data();
          var name = 'Anonim';
          // Hanya resolve nama jika donatur secara eksplisit tidak anonim.
          if (d['isAnonymous'] == false) {
            final userId = str(d, 'userId');
            if (userId.isNotEmpty) {
              if (!cache.containsKey(userId)) {
                try {
                  final profile = await _db.collection('profiles').doc(userId).get();
                  cache[userId] = str(profile.data() ?? {}, 'name', 'Donatur');
                } catch (_) { cache[userId] = 'Donatur'; }
              }
              name = cache[userId]!;
            } else { name = 'Donatur'; }
          }
          result.add(PublicDonation(displayName:name, prayer:str(d, 'prayer'),
            amount:integer(d, 'amount'), paidAt:firestoreDate(d['paidAt'])));
        }
        result.sort((a,b)=>(b.paidAt??DateTime(0)).compareTo(a.paidAt??DateTime(0)));
        return result;
      });

  Future<bool> canManage(String campaignId) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return false;
    if (demo && uid != campaignId) return false;
    final c = await _campaignRef(campaignId).get();
    if (!c.exists) return false;
    if (demo) return c.data()?['ownerUid'] == uid && c.data()?['isDemo'] == true;
    final organizer = str(c.data()!, 'organizerId');
    if (organizer == uid) return true;
    if (organizer.isEmpty) return false;
    final p = await _db.collection('orphanages').doc(organizer).get();
    return p.exists && p.data()?['ownerUid'] == uid;
  }
  Future<void> _requireOwner(String id) async {
    if (!await canManage(id)) throw StateError('Hanya pengelola kampanye yang diizinkan.');
  }
  Future<void> addDisbursement({required String campaignId, required int amount,
      required DateTime date, required String description, required XFile receipt}) async {
    await _requireOwner(campaignId);
    if (amount <= 0 || description.trim().isEmpty || date.isAfter(DateTime.now())) {
      throw ArgumentError('Jumlah, tanggal, dan keterangan pencairan tidak valid.');
    }
    final campaign = await _campaignRef(campaignId).get();
    final old = await _disbursements(campaignId).where('campaignId', isEqualTo: campaignId).get();
    final total = old.docs.fold<int>(0, (sum,d) => sum + integer(d.data(), 'amount'));
    if (total + amount > integer(campaign.data() ?? {}, 'collected')) {
      throw StateError('Pencatatan melebihi dana yang terkumpul.');
    }
    FirestorePhotoService.validateText(description, 'Keterangan');
    final encoded = await FirestorePhotoService.encode(receipt);
    final ref = _disbursements(campaignId).doc();
    await ref.set({'campaignId': campaignId, 'amount': amount, 'date': Timestamp.fromDate(date),
      'description': description.trim(), 'receiptUrl': '', 'receiptBase64': encoded,
      if (demo) 'isDemo': true,
      'createdAt': FieldValue.serverTimestamp()});
  }
  Future<void> addReport({required String campaignId, required String title,
      required String description, required DateTime date, XFile? photo}) async {
    await _requireOwner(campaignId);
    if (title.trim().isEmpty || description.trim().isEmpty || date.isAfter(DateTime.now())) {
      throw ArgumentError('Judul, deskripsi, dan tanggal laporan tidak valid.');
    }
    FirestorePhotoService.validateText(title, 'Judul', maxChars: 200);
    FirestorePhotoService.validateText(description, 'Keterangan');
    final encoded = photo == null ? '' : await FirestorePhotoService.encode(photo);
    final ref = _reports(campaignId).doc();
    await ref.set({'campaignId': campaignId, 'title': title.trim(),
      'description': description.trim(), 'photoUrls': <String>[], 'photoBase64': encoded,
      if (demo) 'isDemo': true,
      'date': Timestamp.fromDate(date), 'createdAt': FieldValue.serverTimestamp()});
  }
}
