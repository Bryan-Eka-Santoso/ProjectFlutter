import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../services/chat_service.dart';
import '../../../services/notification_service.dart';
import 'community_models.dart';

/// Service Firestore untuk Community System milik Bryan.
///
/// Koleksi:
/// - `communities/{communityId}`
/// - `communities/{communityId}/members/{uid}`
/// - `communities/{communityId}/join_requests/{uid}`
/// - `communities/{communityId}/announcements/{id}`
/// - `community_reports/{id}`
///
/// Chat grup komunitas tetap memakai koleksi existing `chats/{chatId}` (`type = 'community'`).
class CommunityService {
  CommunityService({
    FirebaseFirestore? db,
    FirebaseAuth? auth,
    ChatService? chatService,
  }) : _db = db ?? FirebaseFirestore.instance,
       _auth = auth ?? FirebaseAuth.instance,
       _chatService = chatService ?? ChatService(db: db, auth: auth);

  final FirebaseFirestore _db;
  final FirebaseAuth _auth;
  final ChatService _chatService;

  String? get currentUid => _auth.currentUser?.uid;

  String _requireUid() {
    final uid = currentUid;
    if (uid == null) throw StateError('Silakan login terlebih dahulu.');
    return uid;
  }

  CollectionReference<Map<String, dynamic>> get _col =>
      _db.collection('communities');

  Stream<List<Community>> watchCommunities() {
    if (currentUid == null) return Stream.value(const []);
    return _col.snapshots().map((snap) {
      final list = snap.docs.map(Community.fromDoc).toList();
      list.sort((a, b) => b.memberCount.compareTo(a.memberCount));
      return list;
    });
  }

  Stream<Community?> watchCommunity(String communityId) {
    if (currentUid == null || communityId.isEmpty) return Stream.value(null);
    return _col
        .doc(communityId)
        .snapshots()
        .map((d) => d.exists ? Community.fromDoc(d) : null);
  }

  Stream<List<CommunityMember>> watchMembers(String communityId) {
    if (currentUid == null || communityId.isEmpty) {
      return Stream.value(const []);
    }
    return _col.doc(communityId).collection('members').snapshots().map((snap) {
      final list = snap.docs.map(CommunityMember.fromDoc).toList();
      list.sort((a, b) => a.role.index.compareTo(b.role.index));
      return list;
    });
  }

  Stream<List<CommunityJoinRequest>> watchJoinRequests(String communityId) {
    if (currentUid == null || communityId.isEmpty) {
      return Stream.value(const []);
    }
    return _col
        .doc(communityId)
        .collection('join_requests')
        .where('status', isEqualTo: 'pending')
        .snapshots()
        .map((snap) => snap.docs.map(CommunityJoinRequest.fromDoc).toList());
  }

  Stream<List<CommunityAnnouncement>> watchAnnouncements(String communityId) {
    if (currentUid == null || communityId.isEmpty) {
      return Stream.value(const []);
    }
    return _col
        .doc(communityId)
        .collection('announcements')
        .snapshots()
        .map((snap) {
          final list = snap.docs.map(CommunityAnnouncement.fromDoc).toList();
          list.sort(
            (a, b) => (b.createdAt ?? DateTime(0)).compareTo(
              a.createdAt ?? DateTime(0),
            ),
          );
          return list;
        });
  }

  /// Buat komunitas baru + ruang chat grup terhubung + jadikan pembuat Owner.
  Future<Community> createCommunity({
    required String name,
    required String description,
    required String category,
    String location = '',
    String rules = '',
    bool isPrivate = false,
    bool requiresApproval = false,
    String avatarBase64 = '',
  }) async {
    final uid = _requireUid();
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      throw ArgumentError('Nama komunitas wajib diisi.');
    }

    final commRef = _col.doc();
    final chat = await _chatService.createCommunityGroup(
      title: trimmedName,
      description: description,
      communityId: commRef.id,
    );

    final batch = _db.batch()
      ..set(commRef, {
        'name': trimmedName,
        'description': description.trim(),
        'category': category.trim().isEmpty ? 'Kegiatan Sosial' : category.trim(),
        'location': location.trim(),
        'rules': rules.trim(),
        'ownerUid': uid,
        'chatId': chat.id,
        'isPrivate': isPrivate,
        'requiresApproval': requiresApproval,
        'memberCount': 1,
        'avatarBase64': avatarBase64,
        'createdAt': FieldValue.serverTimestamp(),
      })
      ..set(commRef.collection('members').doc(uid), {
        'role': CommunityRole.owner.name,
        'joinedAt': FieldValue.serverTimestamp(),
      });
    await batch.commit();

    return Community(
      id: commRef.id,
      name: trimmedName,
      description: description.trim(),
      category: category.trim(),
      location: location.trim(),
      rules: rules.trim(),
      ownerUid: uid,
      chatId: chat.id,
      isPrivate: isPrivate,
      requiresApproval: requiresApproval,
      memberCount: 1,
      avatarBase64: avatarBase64,
    );
  }

  /// Gabung langsung (untuk komunitas publik tanpa persetujuan) atau kirim join request.
  Future<bool> joinOrRequest(Community community, {String message = ''}) async {
    final uid = _requireUid();
    if (community.requiresApproval || community.isPrivate) {
      await _col.doc(community.id).collection('join_requests').doc(uid).set({
        'uid': uid,
        'message': message.trim(),
        'status': 'pending',
        'createdAt': FieldValue.serverTimestamp(),
      });
      return false; // menunggu persetujuan
    }
    final batch = _db.batch()
      ..set(_col.doc(community.id).collection('members').doc(uid), {
        'role': CommunityRole.member.name,
        'joinedAt': FieldValue.serverTimestamp(),
      })
      ..update(_col.doc(community.id), {'memberCount': FieldValue.increment(1)});
    await batch.commit();
    if (community.chatId.isNotEmpty) {
      await _chatService.joinCommunity(community.chatId);
    }
    return true;
  }

  Future<void> approveJoinRequest(
    Community community,
    CommunityJoinRequest req,
  ) async {
    _requireUid();
    final batch = _db.batch()
      ..set(_col.doc(community.id).collection('members').doc(req.uid), {
        'role': CommunityRole.member.name,
        'joinedAt': FieldValue.serverTimestamp(),
      })
      ..update(
        _col.doc(community.id).collection('join_requests').doc(req.id),
        {'status': 'approved'},
      )
      ..update(_col.doc(community.id), {'memberCount': FieldValue.increment(1)});
    await batch.commit();
    try {
      await NotificationService.createNotification(
        userId: req.uid,
        type: 'community_approved',
        title: 'Permintaan Bergabung Diterima',
        body: 'Selamat datang di komunitas ${community.name}!',
        db: _db,
      );
    } catch (_) {}
  }

  Future<void> rejectJoinRequest(String communityId, String requestId) async {
    _requireUid();
    await _col
        .doc(communityId)
        .collection('join_requests')
        .doc(requestId)
        .update({'status': 'rejected'});
  }

  Future<void> leaveCommunity(Community community) async {
    final uid = _requireUid();
    if (community.ownerUid == uid) {
      throw StateError(
        'Owner tidak dapat keluar sebelum mengalihkan kepemilikan.',
      );
    }
    final batch = _db.batch()
      ..delete(_col.doc(community.id).collection('members').doc(uid))
      ..update(_col.doc(community.id), {'memberCount': FieldValue.increment(-1)});
    await batch.commit();
    if (community.chatId.isNotEmpty) {
      await _chatService.leaveCommunity(community.chatId);
    }
  }

  Future<void> setMemberRole({
    required Community community,
    required String targetUid,
    required CommunityRole newRole,
  }) async {
    _requireUid();
    await _col
        .doc(community.id)
        .collection('members')
        .doc(targetUid)
        .update({'role': newRole.name});
    try {
      await NotificationService.createNotification(
        userId: targetUid,
        type: 'community_role',
        title: 'Perubahan Peran Komunitas',
        body: 'Peran kamu di ${community.name} sekarang: ${newRole.label}.',
        db: _db,
      );
    } catch (_) {}
  }

  Future<void> removeMember({
    required Community community,
    required String targetUid,
  }) async {
    _requireUid();
    final batch = _db.batch()
      ..delete(_col.doc(community.id).collection('members').doc(targetUid))
      ..update(_col.doc(community.id), {'memberCount': FieldValue.increment(-1)});
    await batch.commit();
  }

  Future<void> postAnnouncement({
    required Community community,
    required String title,
    required String body,
  }) async {
    final uid = _requireUid();
    if (title.trim().isEmpty || body.trim().isEmpty) {
      throw ArgumentError('Judul dan isi pengumuman wajib diisi.');
    }
    await _col.doc(community.id).collection('announcements').add({
      'authorId': uid,
      'title': title.trim(),
      'body': body.trim(),
      'createdAt': FieldValue.serverTimestamp(),
    });
    if (community.chatId.isNotEmpty) {
      try {
        await _chatService.sendMessage(
          chatId: community.chatId,
          text: '${title.trim()}\n${body.trim()}',
          messageType: 'announcement',
        );
      } catch (_) {}
    }
  }

  Future<void> reportCommunity({
    required String communityId,
    required String reason,
  }) async {
    final uid = _requireUid();
    if (reason.trim().isEmpty) throw ArgumentError('Alasan wajib diisi.');
    await _db.collection('community_reports').add({
      'communityId': communityId,
      'reporterId': uid,
      'reason': reason.trim(),
      'status': 'open',
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}
