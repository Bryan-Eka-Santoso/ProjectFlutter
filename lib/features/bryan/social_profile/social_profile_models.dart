import 'package:cloud_firestore/cloud_firestore.dart';

/// Privasi tambahan khusus fitur sosial Bryan (`user_social_profiles/{uid}`).
///
/// Tidak mengubah koleksi `users` atau `settings` milik Vincent.
class SocialProfile {
  final String uid;
  final String username;
  final String bio;
  final bool isPublic;
  final String whoCanFriend; // 'everyone' | 'nobody'
  final String whoCanMessage; // 'everyone' | 'friends'
  final bool shareActivity;
  final List<String> pinnedChatIds;
  final List<String> archivedChatIds;
  final List<String> mutedChatIds;
  final DateTime? lastActiveAt;

  const SocialProfile({
    required this.uid,
    this.username = '',
    this.bio = '',
    this.isPublic = true,
    this.whoCanFriend = 'everyone',
    this.whoCanMessage = 'everyone',
    this.shareActivity = true,
    this.pinnedChatIds = const [],
    this.archivedChatIds = const [],
    this.mutedChatIds = const [],
    this.lastActiveAt,
  });

  factory SocialProfile.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final d = doc.data() ?? const <String, dynamic>{};
    return SocialProfile(
      uid: doc.id,
      username: d['username'] as String? ?? '',
      bio: d['bio'] as String? ?? '',
      isPublic: d['isPublic'] != false,
      whoCanFriend: d['whoCanFriend'] as String? ?? 'everyone',
      whoCanMessage: d['whoCanMessage'] as String? ?? 'everyone',
      shareActivity: d['shareActivity'] != false,
      pinnedChatIds: _strList(d['pinnedChatIds']),
      archivedChatIds: _strList(d['archivedChatIds']),
      mutedChatIds: _strList(d['mutedChatIds']),
      lastActiveAt: d['lastActiveAt'] is Timestamp
          ? (d['lastActiveAt'] as Timestamp).toDate()
          : null,
    );
  }

  Map<String, dynamic> toMap() => {
    'username': username.trim().toLowerCase(),
    'bio': bio.trim(),
    'isPublic': isPublic,
    'whoCanFriend': whoCanFriend,
    'whoCanMessage': whoCanMessage,
    'shareActivity': shareActivity,
    'pinnedChatIds': pinnedChatIds,
    'archivedChatIds': archivedChatIds,
    'mutedChatIds': mutedChatIds,
    'lastActiveAt': FieldValue.serverTimestamp(),
  };

  SocialProfile copyWith({
    String? username,
    String? bio,
    bool? isPublic,
    String? whoCanFriend,
    String? whoCanMessage,
    bool? shareActivity,
    List<String>? pinnedChatIds,
    List<String>? archivedChatIds,
    List<String>? mutedChatIds,
  }) => SocialProfile(
    uid: uid,
    username: username ?? this.username,
    bio: bio ?? this.bio,
    isPublic: isPublic ?? this.isPublic,
    whoCanFriend: whoCanFriend ?? this.whoCanFriend,
    whoCanMessage: whoCanMessage ?? this.whoCanMessage,
    shareActivity: shareActivity ?? this.shareActivity,
    pinnedChatIds: pinnedChatIds ?? this.pinnedChatIds,
    archivedChatIds: archivedChatIds ?? this.archivedChatIds,
    mutedChatIds: mutedChatIds ?? this.mutedChatIds,
    lastActiveAt: lastActiveAt,
  );
}

List<String> _strList(dynamic v) =>
    v is List ? v.whereType<String>().toList() : const <String>[];
