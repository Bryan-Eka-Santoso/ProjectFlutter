/// Model data serializable untuk Interactive Demo Mode khusus Bryan.
/// Seluruh state disimpan lokal (SharedPreferences) dan TIDAK PERNAH
/// menyentuh production Firestore.
class DemoUser {
  final String id;
  final String displayName;
  final String username;
  final String? avatarAsset;
  final String bio;
  final bool isOnline;
  final DateTime lastActiveAt;
  final int mutualFriendsCount;
  final bool isOrganization;

  const DemoUser({
    required this.id,
    required this.displayName,
    required this.username,
    this.avatarAsset,
    required this.bio,
    this.isOnline = false,
    required this.lastActiveAt,
    this.mutualFriendsCount = 0,
    this.isOrganization = false,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'displayName': displayName,
    'username': username,
    'avatarAsset': avatarAsset,
    'bio': bio,
    'isOnline': isOnline,
    'lastActiveAt': lastActiveAt.toIso8601String(),
    'mutualFriendsCount': mutualFriendsCount,
    'isOrganization': isOrganization,
  };

  factory DemoUser.fromJson(Map<String, dynamic> j) => DemoUser(
    id: j['id'] as String,
    displayName: j['displayName'] as String,
    username: j['username'] as String? ?? '',
    avatarAsset: j['avatarAsset'] as String?,
    bio: j['bio'] as String? ?? '',
    isOnline: j['isOnline'] == true,
    lastActiveAt:
        DateTime.tryParse(j['lastActiveAt'] as String? ?? '') ?? DateTime.now(),
    mutualFriendsCount: (j['mutualFriendsCount'] as num?)?.toInt() ?? 0,
    isOrganization: j['isOrganization'] == true,
  );
}

enum DemoFriendRelation {
  none,
  friend,
  incomingRequest,
  outgoingRequest,
  blocked,
}

class DemoFriendship {
  final String userId;
  DemoFriendRelation relation;
  DateTime updatedAt;

  DemoFriendship({
    required this.userId,
    required this.relation,
    required this.updatedAt,
  });

  Map<String, dynamic> toJson() => {
    'userId': userId,
    'relation': relation.name,
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory DemoFriendship.fromJson(Map<String, dynamic> j) => DemoFriendship(
    userId: j['userId'] as String,
    relation: DemoFriendRelation.values.firstWhere(
      (e) => e.name == j['relation'],
      orElse: () => DemoFriendRelation.none,
    ),
    updatedAt:
        DateTime.tryParse(j['updatedAt'] as String? ?? '') ?? DateTime.now(),
  );
}

class DemoCampaign {
  final String id;
  final String title;
  final String organizer;
  final String imageAsset;
  final int collected;
  final int target;
  final String description;

  const DemoCampaign({
    required this.id,
    required this.title,
    required this.organizer,
    required this.imageAsset,
    required this.collected,
    required this.target,
    required this.description,
  });

  double get progress => target <= 0 ? 0.0 : (collected / target).clamp(0.0, 1.0);

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'organizer': organizer,
    'imageAsset': imageAsset,
    'collected': collected,
    'target': target,
    'description': description,
  };

  factory DemoCampaign.fromJson(Map<String, dynamic> j) => DemoCampaign(
    id: j['id'] as String,
    title: j['title'] as String,
    organizer: j['organizer'] as String,
    imageAsset: j['imageAsset'] as String,
    collected: (j['collected'] as num).toInt(),
    target: (j['target'] as num).toInt(),
    description: j['description'] as String? ?? '',
  );
}

class DemoChatMessage {
  final String id;
  final String senderId; // 'me' | demo_user_xx | demo_org_xx
  final String senderName;
  final String? senderAvatar;
  String text;
  final DateTime createdAt;
  final String messageType; // text | image | donation_share | announcement
  final String? imageAsset;
  final String? replyToText;
  final String? shareCampaignId;
  final Map<String, List<String>> reactions;
  bool isRead;

  DemoChatMessage({
    required this.id,
    required this.senderId,
    required this.senderName,
    this.senderAvatar,
    required this.text,
    required this.createdAt,
    this.messageType = 'text',
    this.imageAsset,
    this.replyToText,
    this.shareCampaignId,
    Map<String, List<String>>? reactions,
    this.isRead = true,
  }) : reactions = reactions ?? {};

  bool get isMe => senderId == 'me';

  Map<String, dynamic> toJson() => {
    'id': id,
    'senderId': senderId,
    'senderName': senderName,
    'senderAvatar': senderAvatar,
    'text': text,
    'createdAt': createdAt.toIso8601String(),
    'messageType': messageType,
    'imageAsset': imageAsset,
    'replyToText': replyToText,
    'shareCampaignId': shareCampaignId,
    'reactions': reactions,
    'isRead': isRead,
  };

  factory DemoChatMessage.fromJson(Map<String, dynamic> j) {
    final rawReact = j['reactions'];
    final parsedReact = <String, List<String>>{};
    if (rawReact is Map) {
      rawReact.forEach((k, v) {
        if (k is String && v is List) {
          parsedReact[k] = v.whereType<String>().toList();
        }
      });
    }
    return DemoChatMessage(
      id: j['id'] as String,
      senderId: j['senderId'] as String,
      senderName: j['senderName'] as String,
      senderAvatar: j['senderAvatar'] as String?,
      text: j['text'] as String? ?? '',
      createdAt:
          DateTime.tryParse(j['createdAt'] as String? ?? '') ?? DateTime.now(),
      messageType: j['messageType'] as String? ?? 'text',
      imageAsset: j['imageAsset'] as String?,
      replyToText: j['replyToText'] as String?,
      shareCampaignId: j['shareCampaignId'] as String?,
      reactions: parsedReact,
      isRead: j['isRead'] != false,
    );
  }
}

class DemoChatConversation {
  final String id;
  final String type; // personal | organization | community
  final String title;
  final String? peerId;
  final String? communityId;
  final String? avatarAsset;
  final bool isOnline;
  bool isPinned;
  bool isMuted;
  bool isArchived;
  int unreadCount;
  final List<DemoChatMessage> messages;

  DemoChatConversation({
    required this.id,
    required this.type,
    required this.title,
    this.peerId,
    this.communityId,
    this.avatarAsset,
    this.isOnline = false,
    this.isPinned = false,
    this.isMuted = false,
    this.isArchived = false,
    this.unreadCount = 0,
    required this.messages,
  });

  String get lastMessagePreview {
    if (messages.isEmpty) return 'Belum ada pesan';
    final last = messages.last;
    if (last.messageType == 'image') return '📷 Foto';
    if (last.messageType == 'donation_share') {
      return '❤️ Membagikan campaign donasi';
    }
    if (last.messageType == 'announcement') {
      return '📢 ${last.text}';
    }
    if (type == 'community' && !last.isMe) {
      final first = last.senderName.split(' ').first;
      return '$first: ${last.text}';
    }
    return last.text;
  }

  DateTime get lastTime =>
      messages.isEmpty ? DateTime.now() : messages.last.createdAt;

  Map<String, dynamic> toJson() => {
    'id': id,
    'type': type,
    'title': title,
    'peerId': peerId,
    'communityId': communityId,
    'avatarAsset': avatarAsset,
    'isOnline': isOnline,
    'isPinned': isPinned,
    'isMuted': isMuted,
    'isArchived': isArchived,
    'unreadCount': unreadCount,
    'messages': messages.map((m) => m.toJson()).toList(),
  };

  factory DemoChatConversation.fromJson(Map<String, dynamic> j) =>
      DemoChatConversation(
        id: j['id'] as String,
        type: j['type'] as String,
        title: j['title'] as String,
        peerId: j['peerId'] as String?,
        communityId: j['communityId'] as String?,
        avatarAsset: j['avatarAsset'] as String?,
        isOnline: j['isOnline'] == true,
        isPinned: j['isPinned'] == true,
        isMuted: j['isMuted'] == true,
        isArchived: j['isArchived'] == true,
        unreadCount: (j['unreadCount'] as num?)?.toInt() ?? 0,
        messages: (j['messages'] as List? ?? const [])
            .map(
              (m) => DemoChatMessage.fromJson(Map<String, dynamic>.from(m as Map)),
            )
            .toList(),
      );
}

enum DemoCommRole {
  owner,
  admin,
  moderator,
  member;

  String get label => switch (this) {
    DemoCommRole.owner => 'Owner',
    DemoCommRole.admin => 'Admin',
    DemoCommRole.moderator => 'Moderator',
    DemoCommRole.member => 'Member',
  };

  bool get canManageRoles => this == DemoCommRole.owner;
  bool get canManageMembers =>
      this == DemoCommRole.owner || this == DemoCommRole.admin;
  bool get canPostAnnouncement =>
      this == DemoCommRole.owner || this == DemoCommRole.admin;
}

class DemoCommMember {
  final String userId; // 'me' | demo_user_xx
  DemoCommRole role;
  final DateTime joinedAt;

  DemoCommMember({
    required this.userId,
    required this.role,
    required this.joinedAt,
  });

  Map<String, dynamic> toJson() => {
    'userId': userId,
    'role': role.name,
    'joinedAt': joinedAt.toIso8601String(),
  };

  factory DemoCommMember.fromJson(Map<String, dynamic> j) => DemoCommMember(
    userId: j['userId'] as String,
    role: DemoCommRole.values.firstWhere(
      (r) => r.name == j['role'],
      orElse: () => DemoCommRole.member,
    ),
    joinedAt:
        DateTime.tryParse(j['joinedAt'] as String? ?? '') ?? DateTime.now(),
  );
}

class DemoCommAnnouncement {
  final String id;
  final String authorName;
  final String title;
  final String body;
  final DateTime createdAt;

  const DemoCommAnnouncement({
    required this.id,
    required this.authorName,
    required this.title,
    required this.body,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'authorName': authorName,
    'title': title,
    'body': body,
    'createdAt': createdAt.toIso8601String(),
  };

  factory DemoCommAnnouncement.fromJson(Map<String, dynamic> j) =>
      DemoCommAnnouncement(
        id: j['id'] as String,
        authorName: j['authorName'] as String,
        title: j['title'] as String,
        body: j['body'] as String,
        createdAt:
            DateTime.tryParse(j['createdAt'] as String? ?? '') ?? DateTime.now(),
      );
}

class DemoCommGroup {
  final String id;
  String name;
  String description;
  String category;
  bool isPrivate;
  String rules;
  final String avatarAsset;
  final String coverAsset;
  final String conversationId;
  final List<DemoCommMember> members;
  final List<String> joinRequestUserIds;
  final List<String> bannedUserIds;
  final List<DemoCommAnnouncement> announcements;
  final List<String> sharedCampaignIds;
  bool myJoinRequestPending;

  DemoCommGroup({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.isPrivate,
    required this.rules,
    required this.avatarAsset,
    required this.coverAsset,
    required this.conversationId,
    required this.members,
    List<String>? joinRequestUserIds,
    List<String>? bannedUserIds,
    List<DemoCommAnnouncement>? announcements,
    List<String>? sharedCampaignIds,
    this.myJoinRequestPending = false,
  }) : joinRequestUserIds = joinRequestUserIds ?? [],
       bannedUserIds = bannedUserIds ?? [],
       announcements = announcements ?? [],
       sharedCampaignIds = sharedCampaignIds ?? [];

  /// Jumlah anggota SELALU dihitung dinamis dari list `members`.
  int get memberCount => members.length;

  DemoCommMember? get myMembership {
    for (final m in members) {
      if (m.userId == 'me') return m;
    }
    return null;
  }

  bool get isJoined => myMembership != null;

  DemoCommRole? get myRole => myMembership?.role;

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
    'category': category,
    'isPrivate': isPrivate,
    'rules': rules,
    'avatarAsset': avatarAsset,
    'coverAsset': coverAsset,
    'conversationId': conversationId,
    'members': members.map((m) => m.toJson()).toList(),
    'joinRequestUserIds': joinRequestUserIds,
    'bannedUserIds': bannedUserIds,
    'announcements': announcements.map((a) => a.toJson()).toList(),
    'sharedCampaignIds': sharedCampaignIds,
    'myJoinRequestPending': myJoinRequestPending,
  };

  factory DemoCommGroup.fromJson(Map<String, dynamic> j) => DemoCommGroup(
    id: j['id'] as String,
    name: j['name'] as String,
    description: j['description'] as String? ?? '',
    category: j['category'] as String? ?? 'Volunteer',
    isPrivate: j['isPrivate'] == true,
    rules: j['rules'] as String? ?? '',
    avatarAsset: j['avatarAsset'] as String? ?? '',
    coverAsset: j['coverAsset'] as String? ?? '',
    conversationId: j['conversationId'] as String? ?? '',
    members: (j['members'] as List? ?? const [])
        .map(
          (m) => DemoCommMember.fromJson(Map<String, dynamic>.from(m as Map)),
        )
        .toList(),
    joinRequestUserIds: (j['joinRequestUserIds'] as List? ?? const [])
        .whereType<String>()
        .toList(),
    bannedUserIds: (j['bannedUserIds'] as List? ?? const [])
        .whereType<String>()
        .toList(),
    announcements: (j['announcements'] as List? ?? const [])
        .map(
          (a) => DemoCommAnnouncement.fromJson(
            Map<String, dynamic>.from(a as Map),
          ),
        )
        .toList(),
    sharedCampaignIds: (j['sharedCampaignIds'] as List? ?? const [])
        .whereType<String>()
        .toList(),
    myJoinRequestPending: j['myJoinRequestPending'] == true,
  );
}

class DemoNotifEntry {
  final String id;
  final String type;
  final String title;
  final String body;
  final DateTime createdAt;
  bool read;

  DemoNotifEntry({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    required this.createdAt,
    this.read = false,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'type': type,
    'title': title,
    'body': body,
    'createdAt': createdAt.toIso8601String(),
    'read': read,
  };

  factory DemoNotifEntry.fromJson(Map<String, dynamic> j) => DemoNotifEntry(
    id: j['id'] as String,
    type: j['type'] as String,
    title: j['title'] as String,
    body: j['body'] as String,
    createdAt:
        DateTime.tryParse(j['createdAt'] as String? ?? '') ?? DateTime.now(),
    read: j['read'] == true,
  );
}
