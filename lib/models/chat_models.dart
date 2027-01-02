import 'package:cloud_firestore/cloud_firestore.dart';

/// Profil publik user dari koleksi `profiles/{uid}`.
class PublicProfile {
  final String uid;
  final String name;
  final String? photoBase64;
  final String role;

  const PublicProfile({
    required this.uid,
    required this.name,
    this.photoBase64,
    this.role = 'donor',
  });

  bool get isOrphanage => role == 'orphanage';

  factory PublicProfile.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? const <String, dynamic>{};
    return PublicProfile(
      uid: doc.id,
      name: (data['name'] as String?)?.trim().isNotEmpty == true
          ? (data['name'] as String).trim()
          : 'Pengguna Bantu Kita',
      photoBase64: data['photoBase64'] as String?,
      role: data['role'] as String? ?? 'donor',
    );
  }
}

/// Model ruang obrolan dari koleksi `chats/{id}`.
///
/// Field wajib existing dipertahankan (`type`, `members`, `title`, `lastMessage`, `lastAt`).
/// Field baru bersifat opsional & backward-compatible (`communityId`, `description`, `lastSenderId`).
class ChatRoom {
  final String id;
  final String type; // 'direct' | 'community'
  final List<String> members;
  final String title;
  final String description;
  final String? communityId;
  final String lastMessage;
  final String lastSenderId;
  final DateTime? lastAt;
  final DateTime? createdAt;

  const ChatRoom({
    required this.id,
    required this.type,
    required this.members,
    required this.title,
    this.description = '',
    this.communityId,
    this.lastMessage = '',
    this.lastSenderId = '',
    this.lastAt,
    this.createdAt,
  });

  bool get isCommunity => type == 'community';

  bool isMember(String uid) => members.contains(uid);

  String? otherMemberId(String currentUid) {
    if (isCommunity) return null;
    for (final m in members) {
      if (m != currentUid) return m;
    }
    return null;
  }

  factory ChatRoom.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? const <String, dynamic>{};
    final rawMembers = data['members'];
    return ChatRoom(
      id: doc.id,
      type: data['type'] as String? ?? 'direct',
      members: rawMembers is List
          ? rawMembers.whereType<String>().toList()
          : const <String>[],
      title: data['title'] as String? ?? '',
      description: data['description'] as String? ?? '',
      communityId: data['communityId'] as String?,
      lastMessage: data['lastMessage'] as String? ?? '',
      lastSenderId: data['lastSenderId'] as String? ?? '',
      lastAt: _toDate(data['lastAt']),
      createdAt: _toDate(data['createdAt']),
    );
  }

  /// ID deterministik untuk chat langsung agar tidak ada duplikat.
  static String directChatId(String uidA, String uidB) {
    final pair = [uidA, uidB]..sort();
    return 'direct_${pair[0]}_${pair[1]}';
  }
}

/// Model pesan dari subkoleksi `chats/{chatId}/messages/{messageId}`.
///
/// Field wajib existing dipertahankan (`senderId`, `text`, `createdAt`, `readBy`).
/// Field baru bersifat opsional & additive (`messageType`, `photoBase64`, `replyToId`,
/// `replyToText`, `reactions`, `editedAt`, `pinned`, `shareMeta`).
class ChatMessage {
  final String id;
  final String senderId;
  final String text;
  final DateTime? createdAt;
  final List<String> readBy;

  // Additive optional fields
  final String messageType; // text | image | donation_share | announcement
  final String photoBase64;
  final String? replyToId;
  final String? replyToText;
  final Map<String, List<String>> reactions;
  final DateTime? editedAt;
  final bool pinned;
  final Map<String, String>? shareMeta; // shareType, targetId, title, subtitle

  const ChatMessage({
    required this.id,
    required this.senderId,
    required this.text,
    this.createdAt,
    this.readBy = const <String>[],
    this.messageType = 'text',
    this.photoBase64 = '',
    this.replyToId,
    this.replyToText,
    this.reactions = const {},
    this.editedAt,
    this.pinned = false,
    this.shareMeta,
  });

  bool isReadBy(String uid) => readBy.contains(uid);
  bool get isImage => messageType == 'image' && photoBase64.isNotEmpty;
  bool get isShare => messageType == 'donation_share' && shareMeta != null;
  bool get isAnnouncement => messageType == 'announcement';

  factory ChatMessage.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? const <String, dynamic>{};
    final rawReadBy = data['readBy'];
    final rawReactions = data['reactions'];
    final parsedReactions = <String, List<String>>{};
    if (rawReactions is Map) {
      rawReactions.forEach((key, value) {
        if (key is String && value is List) {
          parsedReactions[key] = value.whereType<String>().toList();
        }
      });
    }
    final rawShare = data['shareMeta'];
    Map<String, String>? parsedShare;
    if (rawShare is Map) {
      parsedShare = {};
      rawShare.forEach((k, v) {
        if (k is String && v is String) parsedShare![k] = v;
      });
    }
    return ChatMessage(
      id: doc.id,
      senderId: data['senderId'] as String? ?? '',
      text: data['text'] as String? ?? '',
      createdAt: _toDate(data['createdAt']),
      readBy: rawReadBy is List
          ? rawReadBy.whereType<String>().toList()
          : const <String>[],
      messageType: data['messageType'] as String? ?? 'text',
      photoBase64: data['photoBase64'] as String? ?? '',
      replyToId: data['replyToId'] as String?,
      replyToText: data['replyToText'] as String?,
      reactions: parsedReactions,
      editedAt: _toDate(data['editedAt']),
      pinned: data['pinned'] == true,
      shareMeta: parsedShare,
    );
  }
}

/// Hitung jumlah pesan belum dibaca untuk user tertentu.
int countUnreadMessages(List<ChatMessage> messages, String currentUid) {
  return messages
      .where((m) => m.senderId != currentUid && !m.readBy.contains(currentUid))
      .length;
}

/// Format singkat waktu pesan untuk list chat / bubble pesan.
String formatChatTime(DateTime? date, {bool isEnglish = false}) {
  if (date == null) return '';
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final msgDay = DateTime(date.year, date.month, date.day);
  final diffDays = today.difference(msgDay).inDays;

  if (diffDays == 0) {
    final hh = date.hour.toString().padLeft(2, '0');
    final mm = date.minute.toString().padLeft(2, '0');
    return '$hh.$mm';
  }
  if (diffDays == 1) return isEnglish ? 'Yesterday' : 'Kemarin';
  final dd = date.day.toString().padLeft(2, '0');
  final mo = date.month.toString().padLeft(2, '0');
  return '$dd/$mo';
}

DateTime? _toDate(dynamic value) => value is Timestamp ? value.toDate() : null;
