import 'package:cloud_firestore/cloud_firestore.dart';

/// Hierarki role komunitas.
enum CommunityRole {
  owner,
  admin,
  moderator,
  member;

  static CommunityRole fromString(String? value) => switch (value) {
    'owner' => CommunityRole.owner,
    'admin' => CommunityRole.admin,
    'moderator' => CommunityRole.moderator,
    _ => CommunityRole.member,
  };

  bool get canManageRoles => this == CommunityRole.owner;
  bool get canManageMembers =>
      this == CommunityRole.owner || this == CommunityRole.admin;
  bool get canModerate =>
      this == CommunityRole.owner ||
      this == CommunityRole.admin ||
      this == CommunityRole.moderator;
  bool get canPostAnnouncement =>
      this == CommunityRole.owner || this == CommunityRole.admin;

  String get label => switch (this) {
    CommunityRole.owner => 'Owner',
    CommunityRole.admin => 'Admin',
    CommunityRole.moderator => 'Moderator',
    CommunityRole.member => 'Member',
  };
}

class Community {
  final String id;
  final String name;
  final String description;
  final String category;
  final String location;
  final String rules;
  final String ownerUid;
  final String chatId;
  final bool isPrivate;
  final bool requiresApproval;
  final int memberCount;
  final String avatarBase64;
  final DateTime? createdAt;

  const Community({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.ownerUid,
    this.location = '',
    this.rules = '',
    this.chatId = '',
    this.isPrivate = false,
    this.requiresApproval = false,
    this.memberCount = 1,
    this.avatarBase64 = '',
    this.createdAt,
  });

  factory Community.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final d = doc.data() ?? const <String, dynamic>{};
    return Community(
      id: doc.id,
      name: d['name'] as String? ?? 'Komunitas',
      description: d['description'] as String? ?? '',
      category: d['category'] as String? ?? 'Kegiatan Sosial',
      location: d['location'] as String? ?? '',
      rules: d['rules'] as String? ?? '',
      ownerUid: d['ownerUid'] as String? ?? '',
      chatId: d['chatId'] as String? ?? '',
      isPrivate: d['isPrivate'] == true,
      requiresApproval: d['requiresApproval'] == true,
      memberCount: (d['memberCount'] as num?)?.toInt() ?? 1,
      avatarBase64: d['avatarBase64'] as String? ?? '',
      createdAt: _dt(d['createdAt']),
    );
  }
}

class CommunityMember {
  final String uid;
  final CommunityRole role;
  final DateTime? joinedAt;

  const CommunityMember({
    required this.uid,
    required this.role,
    this.joinedAt,
  });

  factory CommunityMember.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final d = doc.data() ?? const <String, dynamic>{};
    return CommunityMember(
      uid: doc.id,
      role: CommunityRole.fromString(d['role'] as String?),
      joinedAt: _dt(d['joinedAt']),
    );
  }
}

class CommunityJoinRequest {
  final String id;
  final String uid;
  final String message;
  final String status; // pending | approved | rejected
  final DateTime? createdAt;

  const CommunityJoinRequest({
    required this.id,
    required this.uid,
    required this.status,
    this.message = '',
    this.createdAt,
  });

  factory CommunityJoinRequest.fromDoc(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final d = doc.data() ?? const <String, dynamic>{};
    return CommunityJoinRequest(
      id: doc.id,
      uid: d['uid'] as String? ?? doc.id,
      message: d['message'] as String? ?? '',
      status: d['status'] as String? ?? 'pending',
      createdAt: _dt(d['createdAt']),
    );
  }
}

class CommunityAnnouncement {
  final String id;
  final String authorId;
  final String title;
  final String body;
  final DateTime? createdAt;

  const CommunityAnnouncement({
    required this.id,
    required this.authorId,
    required this.title,
    required this.body,
    this.createdAt,
  });

  factory CommunityAnnouncement.fromDoc(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final d = doc.data() ?? const <String, dynamic>{};
    return CommunityAnnouncement(
      id: doc.id,
      authorId: d['authorId'] as String? ?? '',
      title: d['title'] as String? ?? '',
      body: d['body'] as String? ?? '',
      createdAt: _dt(d['createdAt']),
    );
  }
}

DateTime? _dt(dynamic v) => v is Timestamp ? v.toDate() : null;
