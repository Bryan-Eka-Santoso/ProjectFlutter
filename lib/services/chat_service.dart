import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';
import '../models/chat_models.dart';
import 'firestore_photo_service.dart';

/// Layanan Firestore untuk fitur Pesan & Komunitas (milik Bryan).
///
/// Seluruh query utama patuh terhadap `firestore.rules` dan tidak membutuhkan
/// composite index tambahan. Operasi advanced (edit/react/pin/typing) menyertakan
/// field additive yang tercantum di `docs/bryan/firestore_rules_proposal.txt`.
class ChatService {
  ChatService({FirebaseFirestore? db, FirebaseAuth? auth})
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

  CollectionReference<Map<String, dynamic>> get _chats =>
      _db.collection('chats');

  CollectionReference<Map<String, dynamic>> _messages(String chatId) =>
      _chats.doc(chatId).collection('messages');

  /// Semua chat (direct & community) di mana user aktif menjadi anggota.
  Stream<List<ChatRoom>> watchAllMyChats() {
    final uid = currentUid;
    if (uid == null) return Stream.value(const []);
    return _chats.where('members', arrayContains: uid).snapshots().map((snap) {
      final list = snap.docs.map(ChatRoom.fromDoc).toList();
      _sortChats(list);
      return list;
    });
  }

  /// Chat langsung realtime yang melibatkan user aktif.
  Stream<List<ChatRoom>> watchDirectChats() {
    return watchAllMyChats().map(
      (list) => list.where((c) => !c.isCommunity).toList(),
    );
  }

  /// Semua grup komunitas relawan (boleh dilihat semua user login).
  Stream<List<ChatRoom>> watchCommunityChats() {
    final uid = currentUid;
    if (uid == null) return Stream.value(const []);
    return _chats.where('type', isEqualTo: 'community').snapshots().map((snap) {
      final list = snap.docs.map(ChatRoom.fromDoc).toList();
      _sortChats(list);
      return list;
    });
  }

  Stream<ChatRoom?> watchChat(String chatId) {
    final uid = currentUid;
    if (uid == null || chatId.isEmpty) return Stream.value(null);
    return _chats
        .doc(chatId)
        .snapshots()
        .map((doc) => doc.exists ? ChatRoom.fromDoc(doc) : null);
  }

  /// Stream pesan realtime (hanya boleh dibaca jika user adalah anggota chat).
  Stream<List<ChatMessage>> watchMessages(String chatId, {int limit = 150}) {
    final uid = currentUid;
    if (uid == null || chatId.isEmpty) return Stream.value(const []);
    return _messages(chatId).limit(limit).snapshots().map((snap) {
      final list = snap.docs.map(ChatMessage.fromDoc).toList();
      list.sort(
        (a, b) => (a.createdAt ?? DateTime.now()).compareTo(
          b.createdAt ?? DateTime.now(),
        ),
      );
      return list;
    });
  }

  /// Stream jumlah pesan belum dibaca pada satu ruang chat.
  Stream<int> watchUnreadCount(String chatId) {
    final uid = currentUid;
    if (uid == null || chatId.isEmpty) return Stream.value(0);
    return watchMessages(chatId).map((msgs) => countUnreadMessages(msgs, uid));
  }

  /// Daftar semua profil publik (termasuk user aktif) untuk resolve nama anggota komunitas.
  Stream<List<PublicProfile>> watchAllProfiles() {
    if (currentUid == null) return Stream.value(const []);
    return _db.collection('profiles').snapshots().map((snap) {
      final list = snap.docs.map(PublicProfile.fromDoc).toList();
      list.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
      return list;
    });
  }

  /// Daftar profil publik user lain untuk memulai chat langsung baru.
  Stream<List<PublicProfile>> watchOtherProfiles() {
    final uid = currentUid;
    if (uid == null) return Stream.value(const []);
    return watchAllProfiles().map(
      (list) => list.where((p) => p.uid != uid).toList(),
    );
  }

  Future<PublicProfile?> getProfile(String uid) async {
    if (uid.isEmpty || currentUid == null) return null;
    final doc = await _db.collection('profiles').doc(uid).get();
    return doc.exists ? PublicProfile.fromDoc(doc) : null;
  }

  /// Cari chat langsung dengan [otherUid], atau buat baru jika belum ada.
  Future<ChatRoom> getOrCreateDirectChat({
    required String otherUid,
    required String otherName,
  }) async {
    final uid = _requireUid();
    if (otherUid.isEmpty || otherUid == uid) {
      throw ArgumentError('Tujuan chat tidak valid.');
    }

    final existingSnap = await _chats
        .where('members', arrayContains: uid)
        .get();
    for (final doc in existingSnap.docs) {
      final room = ChatRoom.fromDoc(doc);
      if (!room.isCommunity && room.members.contains(otherUid)) {
        return room;
      }
    }

    final chatId = ChatRoom.directChatId(uid, otherUid);
    final members = [uid, otherUid]..sort();
    await _chats.doc(chatId).set({
      'type': 'direct',
      'members': members,
      'title': otherName.trim().isEmpty ? 'Chat' : otherName.trim(),
      'lastMessage': '',
      'lastSenderId': '',
      'lastAt': FieldValue.serverTimestamp(),
      'createdAt': FieldValue.serverTimestamp(),
    });
    return ChatRoom(
      id: chatId,
      type: 'direct',
      members: members,
      title: otherName.trim().isEmpty ? 'Chat' : otherName.trim(),
    );
  }

  /// Buat grup komunitas relawan baru; pembuat otomatis bergabung.
  Future<ChatRoom> createCommunityGroup({
    required String title,
    String description = '',
    String? communityId,
  }) async {
    final uid = _requireUid();
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) {
      throw ArgumentError('Nama komunitas wajib diisi.');
    }
    if (trimmedTitle.length > 100) {
      throw ArgumentError('Nama komunitas maksimal 100 karakter.');
    }
    final trimmedDesc = description.trim();
    if (trimmedDesc.length > 500) {
      throw ArgumentError('Deskripsi maksimal 500 karakter.');
    }

    final ref = _chats.doc();
    await ref.set({
      'type': 'community',
      'members': [uid],
      'title': trimmedTitle,
      'description': trimmedDesc,
      if (communityId != null && communityId.isNotEmpty)
        'communityId': communityId,
      'lastMessage': '',
      'lastSenderId': '',
      'lastAt': FieldValue.serverTimestamp(),
      'createdAt': FieldValue.serverTimestamp(),
    });
    return ChatRoom(
      id: ref.id,
      type: 'community',
      members: [uid],
      title: trimmedTitle,
      description: trimmedDesc,
      communityId: communityId,
    );
  }

  Future<void> joinCommunity(String chatId) async {
    final uid = _requireUid();
    await _chats.doc(chatId).update({
      'members': FieldValue.arrayUnion([uid]),
    });
  }

  Future<void> leaveCommunity(String chatId) async {
    final uid = _requireUid();
    await _chats.doc(chatId).update({
      'members': FieldValue.arrayRemove([uid]),
    });
  }

  /// Kirim pesan teks (dengan dukungan opsional reply & tipe announcement).
  Future<void> sendMessage({
    required String chatId,
    required String text,
    String? replyToId,
    String? replyToText,
    String messageType = 'text',
  }) async {
    final uid = _requireUid();
    final trimmed = text.trim();
    if (trimmed.isEmpty) throw ArgumentError('Pesan tidak boleh kosong.');
    if (trimmed.length > 2000) {
      throw ArgumentError('Pesan maksimal 2000 karakter.');
    }

    final batch = _db.batch();
    final msgRef = _messages(chatId).doc();
    batch.set(msgRef, {
      'senderId': uid,
      'text': trimmed,
      'createdAt': FieldValue.serverTimestamp(),
      'readBy': [uid],
      'messageType': messageType,
      if (replyToId != null && replyToId.isNotEmpty) 'replyToId': replyToId,
      if (replyToText != null && replyToText.isNotEmpty)
        'replyToText': replyToText.length > 140
            ? '${replyToText.substring(0, 140)}…'
            : replyToText,
    });
    batch.update(_chats.doc(chatId), {
      'lastMessage': messageType == 'announcement' ? '[Pengumuman] $trimmed' : trimmed,
      'lastSenderId': uid,
      'lastAt': FieldValue.serverTimestamp(),
    });
    await batch.commit();
  }

  /// Kirim foto terkompresi (JPEG Base64 ≤ 560k chars, kompatibel paket Spark).
  Future<void> sendImageMessage({
    required String chatId,
    required XFile photo,
    String caption = '',
  }) async {
    final uid = _requireUid();
    final encoded = await FirestorePhotoService.encode(photo);
    final label = caption.trim().isEmpty ? '[Foto]' : caption.trim();
    if (label.length > 2000) throw ArgumentError('Caption maksimal 2000 karakter.');

    final batch = _db.batch();
    final msgRef = _messages(chatId).doc();
    batch.set(msgRef, {
      'senderId': uid,
      'text': label,
      'createdAt': FieldValue.serverTimestamp(),
      'readBy': [uid],
      'messageType': 'image',
      'photoBase64': encoded,
    });
    batch.update(_chats.doc(chatId), {
      'lastMessage': caption.trim().isEmpty ? '📷 Foto' : '📷 $label',
      'lastSenderId': uid,
      'lastAt': FieldValue.serverTimestamp(),
    });
    await batch.commit();
  }

  /// Kirim kartu berbagi donasi / panti / kebutuhan / report / achievement.
  Future<void> sendDonationShare({
    required String chatId,
    required String shareType,
    required String targetId,
    required String title,
    required String subtitle,
    String caption = '',
  }) async {
    final uid = _requireUid();
    final summary = title.trim().isEmpty ? 'Berbagi kebaikan' : title.trim();
    final cleanCaption = caption.trim();
    if (cleanCaption.length > 500) {
      throw ArgumentError('Caption maksimal 500 karakter.');
    }

    final batch = _db.batch();
    final msgRef = _messages(chatId).doc();
    batch.set(msgRef, {
      'senderId': uid,
      'text': cleanCaption.isNotEmpty ? cleanCaption : summary,
      'createdAt': FieldValue.serverTimestamp(),
      'readBy': [uid],
      'messageType': 'donation_share',
      'shareMeta': {
        'shareType': shareType,
        'targetId': targetId,
        'title': title.trim(),
        'subtitle': subtitle.trim(),
        if (cleanCaption.isNotEmpty) 'caption': cleanCaption,
      },
    });
    batch.update(_chats.doc(chatId), {
      'lastMessage': cleanCaption.isNotEmpty
          ? '💙 $cleanCaption'
          : '💙 Membagikan $summary',
      'lastSenderId': uid,
      'lastAt': FieldValue.serverTimestamp(),
    });
    await batch.commit();
  }

  /// Bagikan campaign/panti langsung ke teman (otomatis buat/pakai chat direct deterministik).
  Future<ChatRoom> sendDonationShareToUser({
    required String otherUid,
    required String otherName,
    required String shareType,
    required String targetId,
    required String title,
    required String subtitle,
    String caption = '',
  }) async {
    final room = await getOrCreateDirectChat(
      otherUid: otherUid,
      otherName: otherName,
    );
    await sendDonationShare(
      chatId: room.id,
      shareType: shareType,
      targetId: targetId,
      title: title,
      subtitle: subtitle,
      caption: caption,
    );
    return room;
  }

  /// Edit pesan milik sendiri (memerlukan rules patch Bryan untuk `text` + `editedAt`).
  Future<void> editMessage({
    required String chatId,
    required String messageId,
    required String newText,
  }) async {
    _requireUid();
    final trimmed = newText.trim();
    if (trimmed.isEmpty) throw ArgumentError('Pesan tidak boleh kosong.');
    if (trimmed.length > 2000) throw ArgumentError('Pesan maksimal 2000 karakter.');
    await _messages(chatId).doc(messageId).update({
      'text': trimmed,
      'editedAt': FieldValue.serverTimestamp(),
    });
  }

  /// Tambah atau hapus reaksi emoji (memerlukan rules patch Bryan untuk `reactions`).
  Future<void> toggleReaction({
    required String chatId,
    required String messageId,
    required String emoji,
    required bool currentlyReacted,
  }) async {
    final uid = _requireUid();
    await _messages(chatId).doc(messageId).update({
      'reactions.$emoji': currentlyReacted
          ? FieldValue.arrayRemove([uid])
          : FieldValue.arrayUnion([uid]),
    });
  }

  /// Sematkan/lepas sematan pesan (memerlukan rules patch Bryan untuk `pinned`).
  Future<void> togglePinMessage({
    required String chatId,
    required String messageId,
    required bool pinned,
  }) async {
    _requireUid();
    await _messages(chatId).doc(messageId).update({'pinned': pinned});
  }

  /// Indikator sedang mengetik (subkoleksi `typing/{uid}`, non-blocking jika rules belum di-deploy).
  Future<void> setTyping({
    required String chatId,
    required bool isTyping,
  }) async {
    final uid = currentUid;
    if (uid == null) return;
    try {
      final ref = _chats.doc(chatId).collection('typing').doc(uid);
      if (isTyping) {
        await ref.set({'updatedAt': FieldValue.serverTimestamp()});
      } else {
        await ref.delete();
      }
    } catch (_) {
      // Abaikan jika rules belum mendukung subkoleksi typing.
    }
  }

  /// Stream uid pengguna lain yang sedang mengetik dalam 10 detik terakhir.
  Stream<List<String>> watchTypingUsers(String chatId) {
    final uid = currentUid;
    if (uid == null) return Stream.value(const []);
    return _chats
        .doc(chatId)
        .collection('typing')
        .snapshots()
        .map((snap) {
          final cutoff = DateTime.now().subtract(const Duration(seconds: 10));
          return snap.docs
              .where((d) {
                if (d.id == uid) return false;
                final t = d.data()['updatedAt'];
                return t is Timestamp && t.toDate().isAfter(cutoff);
              })
              .map((d) => d.id)
              .toList();
        })
        .handleError((_) {});
  }

  /// Tandai pesan dari pengguna lain sebagai sudah dibaca oleh user aktif.
  Future<void> markMessagesAsRead(
    String chatId,
    List<ChatMessage> messages,
  ) async {
    final uid = currentUid;
    if (uid == null) return;
    final unread = messages
        .where((m) => m.senderId != uid && !m.readBy.contains(uid))
        .toList();
    if (unread.isEmpty) return;

    final batch = _db.batch();
    for (final msg in unread.take(400)) {
      batch.update(_messages(chatId).doc(msg.id), {
        'readBy': FieldValue.arrayUnion([uid]),
      });
    }
    await batch.commit();
  }

  Future<void> deleteMessage({
    required String chatId,
    required String messageId,
  }) async {
    _requireUid();
    await _messages(chatId).doc(messageId).delete();
  }

  void _sortChats(List<ChatRoom> list) {
    list.sort((a, b) {
      final atA = a.lastAt ?? a.createdAt ?? DateTime(0);
      final atB = b.lastAt ?? b.createdAt ?? DateTime(0);
      return atB.compareTo(atA);
    });
  }
}
