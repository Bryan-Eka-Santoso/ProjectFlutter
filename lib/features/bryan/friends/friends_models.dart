import 'package:cloud_firestore/cloud_firestore.dart';

/// Status relasi pertemanan (`friendships/{canonicalId}`).
enum FriendshipStatus {
  none,
  pendingSent,
  pendingReceived,
  accepted,
}

class FriendshipRecord {
  final String id;
  final List<String> users;
  final String requesterId;
  final String status; // 'pending' | 'accepted' | 'rejected'
  final DateTime? updatedAt;

  const FriendshipRecord({
    required this.id,
    required this.users,
    required this.requesterId,
    required this.status,
    this.updatedAt,
  });

  String? otherUserId(String currentUid) {
    for (final u in users) {
      if (u != currentUid) return u;
    }
    return null;
  }

  FriendshipStatus relationFor(String currentUid) {
    if (status == 'accepted') return FriendshipStatus.accepted;
    if (status == 'pending') {
      return requesterId == currentUid
          ? FriendshipStatus.pendingSent
          : FriendshipStatus.pendingReceived;
    }
    return FriendshipStatus.none;
  }

  /// ID kanonikal pasangan user agar tidak ada duplikat friendship.
  static String canonicalId(String uidA, String uidB) {
    final pair = [uidA, uidB]..sort();
    return '${pair[0]}_${pair[1]}';
  }

  factory FriendshipRecord.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final d = doc.data() ?? const <String, dynamic>{};
    final rawUsers = d['users'];
    return FriendshipRecord(
      id: doc.id,
      users: rawUsers is List
          ? rawUsers.whereType<String>().toList()
          : const <String>[],
      requesterId: d['requesterId'] as String? ?? '',
      status: d['status'] as String? ?? 'pending',
      updatedAt: d['updatedAt'] is Timestamp
          ? (d['updatedAt'] as Timestamp).toDate()
          : null,
    );
  }
}

/// Blokir pengguna (`user_blocks/{blockerUid_blockedUid}`).
class BlockRecord {
  final String id;
  final String blockerId;
  final String blockedId;
  final DateTime? createdAt;

  const BlockRecord({
    required this.id,
    required this.blockerId,
    required this.blockedId,
    this.createdAt,
  });

  static String canonicalId(String blockerId, String blockedId) =>
      '${blockerId}_$blockedId';

  factory BlockRecord.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final d = doc.data() ?? const <String, dynamic>{};
    return BlockRecord(
      id: doc.id,
      blockerId: d['blockerId'] as String? ?? '',
      blockedId: d['blockedId'] as String? ?? '',
      createdAt: d['createdAt'] is Timestamp
          ? (d['createdAt'] as Timestamp).toDate()
          : null,
    );
  }
}
