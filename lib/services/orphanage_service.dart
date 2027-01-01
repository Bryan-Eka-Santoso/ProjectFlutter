import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';
import '../models/orphanage.dart';
import 'firestore_photo_service.dart';

/// Semua akses database fitur Gilbert berada di service, bukan di screen.
class OrphanageService {
  OrphanageService({FirebaseFirestore? db, FirebaseAuth? auth})
      : _db = db ?? FirebaseFirestore.instance,
        _auth = auth ?? FirebaseAuth.instance;
  final FirebaseFirestore _db;
  final FirebaseAuth _auth;
  String get uid {
    final value = _auth.currentUser?.uid;
    if (value == null) throw StateError('Silakan login terlebih dahulu.');
    return value;
  }
  CollectionReference<Data> get _orphans => _db.collection('orphanages');
  CollectionReference<Data> get _needs => _db.collection('needs');
  CollectionReference<Data> get _posts => _db.collection('posts');

  Stream<List<Orphanage>> watchOrphanages() => _orphans.snapshots().map(
    (s) => s.docs.map(Orphanage.fromDoc).toList());
  Stream<Orphanage?> watchOrphanage(String id) => _orphans.doc(id).snapshots().map(
    (d) => d.exists ? Orphanage.fromDoc(d) : null);
  Future<Orphanage?> getOrphanage(String id) async {
    if (id.isEmpty) return null;
    final d = await _orphans.doc(id).get();
    return d.exists ? Orphanage.fromDoc(d) : null;
  }
  Future<Orphanage?> findOwnedOrphanage() async {
    final u = uid;
    final user = await _db.collection('users').doc(u).get();
    final linked = str(user.data() ?? {}, 'orphanageId');
    if (linked.isNotEmpty) {
      final p = await getOrphanage(linked);
      if (p?.ownerUid == u) return p;
    }
    final s = await _orphans.where('ownerUid', isEqualTo: u).limit(1).get();
    return s.docs.isEmpty ? null : Orphanage.fromDoc(s.docs.first);
  }
  Stream<List<NeedRecord>> watchNeeds({String? orphanageId}) {
    Query<Data> query = _needs;
    if (orphanageId != null) query = query.where('orphanageId', isEqualTo: orphanageId);
    return query.snapshots().asyncMap((s) async {
      final ids = s.docs.map((d) => str(d.data(), 'orphanageId')).where((id) => id.isNotEmpty).toSet();
      final p = await Future.wait(ids.map((id) async => MapEntry(id, await getOrphanage(id))));
      final parents = Map<String, Orphanage?>.fromEntries(p);
      final result = s.docs.map((d) => NeedRecord.fromDoc(d, parents[str(d.data(), 'orphanageId')])).toList();
      result.sort((a,b) => (a.deadline ?? DateTime(9999)).compareTo(b.deadline ?? DateTime(9999)));
      return result;
    });
  }
  Stream<NeedRecord?> watchNeed(String id) => _needs.doc(id).snapshots().asyncMap((d) async {
    if (!d.exists) return null;
    final p = await getOrphanage(str(d.data()!, 'orphanageId'));
    return NeedRecord.fromDoc(d, p);
  });
  Stream<List<OrphanagePost>> watchPosts(String orphanageId) =>
    _posts.where('orphanageId', isEqualTo: orphanageId).snapshots().map((s) {
      final list = s.docs.map(OrphanagePost.fromDoc).toList();
      list.sort((a,b) => (b.createdAt ?? DateTime(0)).compareTo(a.createdAt ?? DateTime(0)));
      return list;
    });

  /// Pendaftaran profil panti sendiri: status verifikasi hanya admin yang boleh mengubah.
  Future<String> createOrphanage({required String name, required String address,
      required String description, required double lat, required double lng}) async {
    final u = uid;
    if (name.trim().isEmpty || address.trim().isEmpty || !lat.isFinite || !lng.isFinite ||
        lat.abs() > 90 || lng.abs() > 180) throw ArgumentError('Data profil atau koordinat tidak valid.');
    FirestorePhotoService.validateText(name, 'Nama panti', maxChars: 200);
    FirestorePhotoService.validateText(address, 'Alamat', maxChars: 500);
    FirestorePhotoService.validateText(description, 'Deskripsi');
    final userRef = _db.collection('users').doc(u);
    final pRef = _orphans.doc(u);
    await _db.runTransaction((tx) async {
      final user = await tx.get(userRef);
      final existing = await tx.get(pRef);
      final m = user.data() ?? {};
      if (m['role'] != 'orphanage') throw StateError('Ubah mode akun menjadi Panti Asuhan.');
      if (existing.exists || str(m, 'orphanageId').isNotEmpty) {
        throw StateError('Akun sudah terhubung dengan profil panti.');
      }
      tx.set(pRef, {'ownerUid': u, 'name': name.trim(), 'address': address.trim(),
        'description': description.trim(), 'lat': lat, 'lng': lng, 'verified': false,
        'photoUrl': '', 'createdAt': FieldValue.serverTimestamp()});
      tx.update(userRef, {'orphanageId': pRef.id});
    });
    return pRef.id;
  }
  Future<Orphanage> requireOwner(String orphanageId) async {
    final p = await getOrphanage(orphanageId);
    if (p == null || p.ownerUid != uid) throw StateError('Hanya pengelola panti yang diizinkan.');
    return p;
  }
  /// Data DEMO yang dipicu manual oleh pengelola; tidak berjalan otomatis.
  Future<void> seedDemo(String orphanageId) async {
    final p = await requireOwner(orphanageId);
    final post = _posts.doc('demo_gilbert_${p.id}');
    final need = _needs.doc('demo_gilbert_${p.id}');
    await _db.runTransaction((tx) async {
      final previousPost = await tx.get(post);
      final previousNeed = await tx.get(need);
      if (!previousPost.exists) tx.set(post, {'orphanageId': p.id, 'type': 'post',
        'description': '[DEMO] Kegiatan belajar dan pembagian perlengkapan sekolah.',
        'mediaUrls': <String>[], 'createdAt': FieldValue.serverTimestamp()});
      if (!previousNeed.exists) tx.set(need, {'orphanageId': p.id,
        'title': '[DEMO] Buku tulis', 'period': 'Periode demo', 'unit': 'pcs',
        'pricePerUnit': 5000, 'targetQty': 50, 'collectedQty': 0,
        'deadline': Timestamp.fromDate(DateTime.now().add(const Duration(days: 30))),
        'description': 'Kebutuhan untuk pengujian aplikasi, bukan kampanye nyata.',
        'mediaUrls': <String>[], 'orphanageName': p.name, 'location': p.address,
        'createdAt': FieldValue.serverTimestamp()});
    });
  }

  /// Simpan teks dan satu foto Base64 dalam write Firestore yang sama.
  Future<void> createPost({required String orphanageId, required String description, XFile? photo}) async {
    await requireOwner(orphanageId);
    if (description.trim().isEmpty) throw ArgumentError('Deskripsi wajib diisi.');
    FirestorePhotoService.validateText(description, 'Deskripsi');
    final encoded = photo == null ? '' : await FirestorePhotoService.encode(photo);
    final ref = _posts.doc();
    await ref.set({'orphanageId': orphanageId, 'type': 'post', 'description': description.trim(),
      'mediaUrls': <String>[], 'photoBase64': encoded, 'createdAt': FieldValue.serverTimestamp()});
  }
  Future<void> createNeed({required String orphanageId, required String title,
    required String description, required String period, required String unit,
    required int pricePerUnit, required int targetQty, required DateTime deadline, XFile? photo}) async {
    final p = await requireOwner(orphanageId);
    if (title.trim().isEmpty || unit.trim().isEmpty || period.trim().isEmpty ||
        targetQty <= 0 || pricePerUnit <= 0 || targetQty > 1000000 ||
        pricePerUnit > 1000000000 || !deadline.isAfter(DateTime.now())) {
      throw ArgumentError('Judul, periode, satuan, jumlah, harga, dan tenggat harus valid.');
    }
    FirestorePhotoService.validateText(title, 'Judul', maxChars: 200);
    FirestorePhotoService.validateText(period, 'Periode', maxChars: 100);
    FirestorePhotoService.validateText(unit, 'Satuan', maxChars: 30);
    FirestorePhotoService.validateText(description, 'Deskripsi');
    final encoded = photo == null ? '' : await FirestorePhotoService.encode(photo);
    final ref = _needs.doc();
    await ref.set({'orphanageId': orphanageId, 'title': title.trim(), 'period': period.trim(),
      'unit': unit.trim(), 'pricePerUnit': pricePerUnit, 'targetQty': targetQty, 'collectedQty': 0,
      'deadline': Timestamp.fromDate(deadline), 'description': description.trim(),
      'orphanageName': p.name, 'location': p.address, 'mediaUrls': <String>[],
      'photoBase64': encoded, 'createdAt': FieldValue.serverTimestamp()});
  }
}
