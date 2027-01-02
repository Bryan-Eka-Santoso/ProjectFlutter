import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../reminders/reminder_models.dart';
import 'demo_models.dart';
import 'demo_seed.dart';

/// Repository tunggal in-memory + persisten (`SharedPreferences`) untuk
/// Interactive Demo Mode khusus Bryan.
///
/// Tidak pernah menulis ke Firebase production!
class DemoRepository extends ChangeNotifier {
  DemoRepository._() {
    _seedFresh();
  }

  static final DemoRepository instance = DemoRepository._();

  static const _storageKey = 'bryan_interactive_demo_state_v1';
  static const _modeKey = 'bryan_interactive_demo_mode_v1';
  static const bool defaultBuildDemoMode = bool.fromEnvironment('DEMO_MODE');

  bool _loaded = false;
  bool demoMode = defaultBuildDemoMode;

  late List<DemoUser> users;
  late List<DemoFriendship> friendships;
  late List<DemoCampaign> campaigns;
  late List<DemoCommGroup> communities;
  late List<DemoChatConversation> conversations;
  late List<DemoNotifEntry> notifications;
  late List<DonationReminder> reminders;

  void _seedFresh() {
    final now = DateTime.now();
    users = DemoSeed.users(now);
    friendships = DemoSeed.friendships(now);
    campaigns = DemoSeed.campaigns();
    communities = DemoSeed.communities(now);
    conversations = DemoSeed.conversations(now);
    notifications = DemoSeed.notifications(now);
    reminders = DemoSeed.reminders(now);
  }

  /// Muat state demo tersimpan dari SharedPreferences (aman dipanggil berkali-kali).
  Future<void> ensureLoaded() async {
    if (_loaded) return;
    _loaded = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      if (prefs.containsKey(_modeKey)) {
        demoMode = prefs.getBool(_modeKey) ?? defaultBuildDemoMode;
      }
      final raw = prefs.getString(_storageKey);
      if (raw != null && raw.isNotEmpty) {
        final map = jsonDecode(raw) as Map<String, dynamic>;
        users = (map['users'] as List)
            .map((e) => DemoUser.fromJson(Map<String, dynamic>.from(e as Map)))
            .toList();
        friendships = (map['friendships'] as List)
            .map(
              (e) =>
                  DemoFriendship.fromJson(Map<String, dynamic>.from(e as Map)),
            )
            .toList();
        campaigns = (map['campaigns'] as List)
            .map(
              (e) => DemoCampaign.fromJson(Map<String, dynamic>.from(e as Map)),
            )
            .toList();
        communities = (map['communities'] as List)
            .map(
              (e) =>
                  DemoCommGroup.fromJson(Map<String, dynamic>.from(e as Map)),
            )
            .toList();
        conversations = (map['conversations'] as List)
            .map(
              (e) => DemoChatConversation.fromJson(
                Map<String, dynamic>.from(e as Map),
              ),
            )
            .toList();
        notifications = (map['notifications'] as List)
            .map(
              (e) =>
                  DemoNotifEntry.fromJson(Map<String, dynamic>.from(e as Map)),
            )
            .toList();
        if (map['reminders'] is List) {
          reminders = (map['reminders'] as List)
              .map(
                (e) => DonationReminder.fromJson(
                  Map<String, dynamic>.from(e as Map),
                ),
              )
              .toList();
        } else {
          reminders = DemoSeed.reminders(DateTime.now());
        }
      }
    } catch (_) {
      _seedFresh();
    }
    notifyListeners();
  }

  Future<void> _persist() async {
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_modeKey, demoMode);
      final encoded = jsonEncode({
        'users': users.map((e) => e.toJson()).toList(),
        'friendships': friendships.map((e) => e.toJson()).toList(),
        'campaigns': campaigns.map((e) => e.toJson()).toList(),
        'communities': communities.map((e) => e.toJson()).toList(),
        'conversations': conversations.map((e) => e.toJson()).toList(),
        'notifications': notifications.map((e) => e.toJson()).toList(),
        'reminders': reminders.map((e) => e.toJson()).toList(),
      });
      await prefs.setString(_storageKey, encoded);
    } catch (_) {
      // Tetap lanjut in-memory jika SharedPreferences tidak tersedia (mis. unit test).
    }
  }

  Future<void> setDemoMode(bool value) async {
    demoMode = value;
    await _persist();
  }

  /// Reset seluruh data demo kembali ke initial seed.
  Future<void> resetDemoData() async {
    _seedFresh();
    await _persist();
  }

  // ---------- Lookup Helpers ----------

  DemoUser? userById(String id) {
    if (id == 'me') return null;
    for (final u in users) {
      if (u.id == id) return u;
    }
    return null;
  }

  DemoCampaign? campaignById(String? id) {
    if (id == null || id.isEmpty) return null;
    for (final c in campaigns) {
      if (c.id == id) return c;
    }
    return null;
  }

  DemoCommGroup? communityById(String? id) {
    if (id == null || id.isEmpty) return null;
    for (final c in communities) {
      if (c.id == id) return c;
    }
    return null;
  }

  DemoChatConversation? conversationById(String? id) {
    if (id == null || id.isEmpty) return null;
    for (final c in conversations) {
      if (c.id == id) return c;
    }
    return null;
  }

  List<DemoUser> get peopleUsers =>
      users.where((u) => !u.isOrganization).toList();

  List<DemoUser> get organizationUsers =>
      users.where((u) => u.isOrganization).toList();

  int get totalUnreadMessages =>
      activeConversations.fold<int>(0, (sum, c) => sum + c.unreadCount);

  int get unreadNotificationsCount =>
      notifications.where((n) => !n.read).length;

  /// Percakapan aktif (komunitas yang sudah keluar disembunyikan dari inbox!).
  List<DemoChatConversation> get activeConversations {
    final list = conversations.where((c) {
      if (c.isArchived) return false;
      if (c.type == 'community' && c.communityId != null) {
        final comm = communityById(c.communityId);
        if (comm != null && !comm.isJoined) return false;
      }
      return true;
    }).toList();
    list.sort((a, b) {
      final pA = a.isPinned ? 1 : 0;
      final pB = b.isPinned ? 1 : 0;
      if (pA != pB) return pB.compareTo(pA);
      return b.lastTime.compareTo(a.lastTime);
    });
    return list;
  }

  // ---------- Friends CRUD ----------

  DemoFriendRelation relationOf(String userId) {
    for (final f in friendships) {
      if (f.userId == userId) return f.relation;
    }
    return DemoFriendRelation.none;
  }

  DemoFriendship? friendshipOf(String userId) {
    for (final f in friendships) {
      if (f.userId == userId) return f;
    }
    return null;
  }

  List<DemoUser> usersByRelation(DemoFriendRelation rel) =>
      peopleUsers.where((u) => relationOf(u.id) == rel).toList();

  Future<void> _setRelation(String userId, DemoFriendRelation rel) async {
    final existing = friendshipOf(userId);
    if (existing != null) {
      existing.relation = rel;
      existing.updatedAt = DateTime.now();
    } else {
      friendships.add(
        DemoFriendship(userId: userId, relation: rel, updatedAt: DateTime.now()),
      );
    }
  }

  Future<void> sendFriendRequest(String userId) async {
    if (relationOf(userId) == DemoFriendRelation.blocked) {
      throw StateError('Pengguna sedang diblokir.');
    }
    await _setRelation(userId, DemoFriendRelation.outgoingRequest);
    await _persist();
  }

  Future<void> acceptFriendRequest(String userId) async {
    await _setRelation(userId, DemoFriendRelation.friend);
    final name = userById(userId)?.displayName ?? 'Pengguna';
    _addNotification(
      type: 'friend_accepted',
      title: 'Pertemanan Baru',
      body: 'Kamu sekarang berteman dengan $name!',
    );
    await _persist();
  }

  Future<void> rejectFriendRequest(String userId) async {
    await _setRelation(userId, DemoFriendRelation.none);
    await _persist();
  }

  Future<void> cancelFriendRequest(String userId) async {
    await _setRelation(userId, DemoFriendRelation.none);
    await _persist();
  }

  Future<void> removeFriend(String userId) async {
    await _setRelation(userId, DemoFriendRelation.none);
    await _persist();
  }

  Future<void> blockUser(String userId) async {
    await _setRelation(userId, DemoFriendRelation.blocked);
    await _persist();
  }

  Future<void> unblockUser(String userId) async {
    await _setRelation(userId, DemoFriendRelation.none);
    await _persist();
  }

  // ---------- Messaging CRUD ----------

  DemoChatConversation openOrCreateDirectChat(String userId) {
    final existing = conversations.where(
      (c) => c.type != 'community' && c.peerId == userId,
    );
    if (existing.isNotEmpty) return existing.first;

    final user = userById(userId);
    final created = DemoChatConversation(
      id: 'demo_conv_${userId}_${DateTime.now().millisecondsSinceEpoch}',
      type: user?.isOrganization == true ? 'organization' : 'personal',
      title: user?.displayName ?? 'Chat',
      peerId: userId,
      avatarAsset: user?.avatarAsset,
      isOnline: user?.isOnline ?? false,
      messages: [],
    );
    conversations.insert(0, created);
    _persist();
    return created;
  }

  Future<void> sendTextMessage(
    String conversationId,
    String text, {
    String? replyToText,
    String messageType = 'text',
  }) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;
    final conv = conversationById(conversationId);
    if (conv == null) return;
    if (conv.peerId != null &&
        relationOf(conv.peerId!) == DemoFriendRelation.blocked) {
      throw StateError('Pengguna diblokir. Buka blokir untuk mengirim pesan.');
    }
    if (conv.type == 'community' && conv.communityId != null) {
      final comm = communityById(conv.communityId);
      if (comm != null && !comm.isJoined) {
        throw StateError('Kamu harus bergabung ke komunitas untuk mengirim pesan.');
      }
    }

    conv.messages.add(
      DemoChatMessage(
        id: 'dm_${DateTime.now().microsecondsSinceEpoch}',
        senderId: 'me',
        senderName: 'Saya',
        text: trimmed,
        createdAt: DateTime.now(),
        messageType: messageType,
        replyToText: replyToText,
      ),
    );
    await _persist();
  }

  Future<void> sendImageMessage(
    String conversationId,
    String assetPath, {
    String caption = '',
  }) async {
    final conv = conversationById(conversationId);
    if (conv == null) return;
    conv.messages.add(
      DemoChatMessage(
        id: 'img_${DateTime.now().microsecondsSinceEpoch}',
        senderId: 'me',
        senderName: 'Saya',
        text: caption.trim().isEmpty ? 'Foto kegiatan' : caption.trim(),
        createdAt: DateTime.now(),
        messageType: 'image',
        imageAsset: assetPath,
      ),
    );
    await _persist();
  }

  Future<void> sendDonationShare(
    String conversationId,
    String campaignId,
  ) async {
    final conv = conversationById(conversationId);
    final camp = campaignById(campaignId);
    if (conv == null || camp == null) return;
    conv.messages.add(
      DemoChatMessage(
        id: 'share_${DateTime.now().microsecondsSinceEpoch}',
        senderId: 'me',
        senderName: 'Saya',
        text: camp.title,
        createdAt: DateTime.now(),
        messageType: 'donation_share',
        shareCampaignId: camp.id,
      ),
    );
    await _persist();
  }

  Future<void> deleteMessage(String conversationId, String messageId) async {
    final conv = conversationById(conversationId);
    if (conv == null) return;
    conv.messages.removeWhere((m) => m.id == messageId && m.isMe);
    await _persist();
  }

  Future<void> toggleReaction(
    String conversationId,
    String messageId,
    String emoji,
  ) async {
    final conv = conversationById(conversationId);
    if (conv == null) return;
    for (final m in conv.messages) {
      if (m.id == messageId) {
        final list = m.reactions.putIfAbsent(emoji, () => []);
        if (list.contains('me')) {
          list.remove('me');
          if (list.isEmpty) m.reactions.remove(emoji);
        } else {
          list.add('me');
        }
        break;
      }
    }
    await _persist();
  }

  Future<void> markConversationRead(String conversationId) async {
    final conv = conversationById(conversationId);
    if (conv == null) return;
    var changed = conv.unreadCount > 0;
    conv.unreadCount = 0;
    for (final m in conv.messages) {
      if (!m.isRead) {
        m.isRead = true;
        changed = true;
      }
    }
    if (changed) await _persist();
  }

  Future<void> toggleConversationFlag(
    String conversationId, {
    bool? pinned,
    bool? muted,
    bool? archived,
  }) async {
    final conv = conversationById(conversationId);
    if (conv == null) return;
    if (pinned != null) conv.isPinned = pinned;
    if (muted != null) conv.isMuted = muted;
    if (archived != null) conv.isArchived = archived;
    await _persist();
  }

  // ---------- Communities CRUD ----------

  Future<DemoCommGroup> createCommunity({
    required String name,
    required String description,
    required String category,
    required bool isPrivate,
    required String rules,
    String avatarAsset = 'assets/demo/communities/berbagi_kebaikan.jpg',
    String coverAsset = 'assets/demo/donations/renovasi_ruang_belajar.jpg',
  }) async {
    final id = 'demo_community_${DateTime.now().millisecondsSinceEpoch}';
    final convId = 'demo_conv_$id';
    final conv = DemoChatConversation(
      id: convId,
      type: 'community',
      title: name.trim(),
      communityId: id,
      avatarAsset: avatarAsset,
      messages: [
        DemoChatMessage(
          id: 'welcome_$id',
          senderId: 'me',
          senderName: 'Saya',
          text: 'Selamat datang di ${name.trim()}!',
          createdAt: DateTime.now(),
          messageType: 'announcement',
        ),
      ],
    );
    final group = DemoCommGroup(
      id: id,
      name: name.trim(),
      description: description.trim(),
      category: category,
      isPrivate: isPrivate,
      rules: rules.trim(),
      avatarAsset: avatarAsset,
      coverAsset: coverAsset,
      conversationId: convId,
      members: [
        DemoCommMember(
          userId: 'me',
          role: DemoCommRole.owner,
          joinedAt: DateTime.now(),
        ),
      ],
    );
    communities.insert(0, group);
    conversations.insert(0, conv);
    await _persist();
    return group;
  }

  Future<void> editCommunity(
    String communityId, {
    required String name,
    required String description,
    required String rules,
    bool? isPrivate,
  }) async {
    final c = communityById(communityId);
    if (c == null) return;
    if (c.myRole?.canManageMembers != true) {
      throw StateError('Hanya Owner/Admin yang dapat mengedit komunitas.');
    }
    c.name = name.trim();
    c.description = description.trim();
    c.rules = rules.trim();
    if (isPrivate != null) c.isPrivate = isPrivate;
    await _persist();
  }

  /// Gabung langsung (public) atau ajukan permintaan (private).
  Future<bool> joinOrRequestCommunity(String communityId) async {
    final c = communityById(communityId);
    if (c == null || c.isJoined) return false;
    if (c.bannedUserIds.contains('me')) {
      throw StateError('Kamu sedang diblokir dari komunitas ini.');
    }
    if (c.isPrivate) {
      c.myJoinRequestPending = true;
      await _persist();
      return false; // pending approval
    }
    c.members.add(
      DemoCommMember(
        userId: 'me',
        role: DemoCommRole.member,
        joinedAt: DateTime.now(),
      ),
    );
    c.myJoinRequestPending = false;
    if (conversationById(c.conversationId) == null) {
      conversations.add(
        DemoChatConversation(
          id: c.conversationId,
          type: 'community',
          title: c.name,
          communityId: c.id,
          avatarAsset: c.avatarAsset,
          messages: [],
        ),
      );
    }
    _addNotification(
      type: 'community_approved',
      title: 'Bergabung ke Komunitas',
      body: 'Kamu berhasil bergabung ke ${c.name}.',
    );
    await _persist();
    return true;
  }

  Future<void> cancelJoinRequest(String communityId) async {
    final c = communityById(communityId);
    if (c == null) return;
    c.myJoinRequestPending = false;
    await _persist();
  }

  Future<void> approveJoinRequest(String communityId, String userId) async {
    final c = communityById(communityId);
    if (c == null || c.myRole?.canManageMembers != true) return;
    c.joinRequestUserIds.remove(userId);
    c.bannedUserIds.remove(userId);
    if (!c.members.any((m) => m.userId == userId)) {
      c.members.add(
        DemoCommMember(
          userId: userId,
          role: DemoCommRole.member,
          joinedAt: DateTime.now(),
        ),
      );
    }
    final name = userById(userId)?.displayName ?? userId;
    _addNotification(
      type: 'community_approved',
      title: 'Anggota Baru Disetujui',
      body: '$name resmi bergabung ke ${c.name}.',
    );
    await _persist();
  }

  Future<void> rejectJoinRequest(String communityId, String userId) async {
    final c = communityById(communityId);
    if (c == null || c.myRole?.canManageMembers != true) return;
    c.joinRequestUserIds.remove(userId);
    await _persist();
  }

  Future<void> leaveCommunity(String communityId) async {
    final c = communityById(communityId);
    if (c == null || !c.isJoined) return;
    if (c.myRole == DemoCommRole.owner) {
      throw StateError(
        'Owner tidak bisa keluar sebelum mentransfer kepemilikan atau menghapus komunitas.',
      );
    }
    c.members.removeWhere((m) => m.userId == 'me');
    await _persist();
  }

  Future<void> setMemberRole(
    String communityId,
    String userId,
    DemoCommRole newRole,
  ) async {
    final c = communityById(communityId);
    if (c == null || c.myRole?.canManageRoles != true) {
      throw StateError('Hanya Owner yang dapat mengubah peran anggota.');
    }
    for (final m in c.members) {
      if (m.userId == userId) {
        m.role = newRole;
        break;
      }
    }
    final name = userById(userId)?.displayName ?? userId;
    _addNotification(
      type: 'community_role',
      title: 'Peran Diperbarui',
      body: '$name sekarang berperan sebagai ${newRole.label} di ${c.name}.',
    );
    await _persist();
  }

  Future<void> removeMember(String communityId, String userId) async {
    final c = communityById(communityId);
    if (c == null || c.myRole?.canManageMembers != true) return;
    c.members.removeWhere((m) => m.userId == userId && m.role != DemoCommRole.owner);
    await _persist();
  }

  Future<void> banMember(String communityId, String userId) async {
    final c = communityById(communityId);
    if (c == null || c.myRole?.canManageMembers != true) return;
    c.members.removeWhere((m) => m.userId == userId && m.role != DemoCommRole.owner);
    if (!c.bannedUserIds.contains(userId)) c.bannedUserIds.add(userId);
    await _persist();
  }

  Future<void> unbanMember(String communityId, String userId) async {
    final c = communityById(communityId);
    if (c == null || c.myRole?.canManageMembers != true) return;
    c.bannedUserIds.remove(userId);
    await _persist();
  }

  Future<void> transferOwnership(String communityId, String newOwnerUid) async {
    final c = communityById(communityId);
    if (c == null || c.myRole != DemoCommRole.owner) {
      throw StateError('Hanya Owner yang dapat mentransfer kepemilikan.');
    }
    for (final m in c.members) {
      if (m.userId == 'me') m.role = DemoCommRole.admin;
      if (m.userId == newOwnerUid) m.role = DemoCommRole.owner;
    }
    await _persist();
  }

  Future<void> deleteCommunity(String communityId) async {
    final c = communityById(communityId);
    if (c == null || c.myRole != DemoCommRole.owner) {
      throw StateError('Hanya Owner yang dapat menghapus komunitas.');
    }
    communities.removeWhere((g) => g.id == communityId);
    conversations.removeWhere((cv) => cv.communityId == communityId);
    await _persist();
  }

  Future<void> postAnnouncement(
    String communityId, {
    required String title,
    required String body,
  }) async {
    final c = communityById(communityId);
    if (c == null || c.myRole?.canPostAnnouncement != true) {
      throw StateError('Hanya Owner/Admin yang dapat membuat pengumuman.');
    }
    c.announcements.insert(
      0,
      DemoCommAnnouncement(
        id: 'ann_${DateTime.now().microsecondsSinceEpoch}',
        authorName: 'Saya (${c.myRole!.label})',
        title: title.trim(),
        body: body.trim(),
        createdAt: DateTime.now(),
      ),
    );
    final conv = conversationById(c.conversationId);
    conv?.messages.add(
      DemoChatMessage(
        id: 'annm_${DateTime.now().microsecondsSinceEpoch}',
        senderId: 'me',
        senderName: 'Saya',
        text: '${title.trim()}\n${body.trim()}',
        createdAt: DateTime.now(),
        messageType: 'announcement',
      ),
    );
    _addNotification(
      type: 'community_announcement',
      title: 'Pengumuman di ${c.name}',
      body: title.trim(),
    );
    await _persist();
  }

  // ---------- Notifications CRUD ----------

  void _addNotification({
    required String type,
    required String title,
    required String body,
  }) {
    final exists = notifications.any(
      (n) =>
          n.title == title &&
          n.body == body &&
          DateTime.now().difference(n.createdAt).inSeconds < 10,
    );
    if (exists) return;
    notifications.insert(
      0,
      DemoNotifEntry(
        id: 'dn_${DateTime.now().microsecondsSinceEpoch}',
        type: type,
        title: title,
        body: body,
        createdAt: DateTime.now(),
      ),
    );
  }

  Future<void> markNotificationRead(String id) async {
    for (final n in notifications) {
      if (n.id == id) {
        n.read = true;
        break;
      }
    }
    await _persist();
  }

  Future<void> markAllNotificationsRead() async {
    for (final n in notifications) {
      n.read = true;
    }
    await _persist();
  }

  Future<void> deleteNotification(String id) async {
    notifications.removeWhere((n) => n.id == id);
    await _persist();
  }

  // ---------- Donation Reminders CRUD ----------

  DonationReminder? reminderById(String id) {
    for (final r in reminders) {
      if (r.id == id) return r;
    }
    return null;
  }

  List<DonationReminder> get upcomingReminders {
    final now = DateTime.now();
    final active = reminders
        .where((r) => r.enabled && !r.completed && r.nextRunDate(now: now) != null)
        .toList();
    active.sort(
      (a, b) => a.nextRunDate(now: now)!.compareTo(b.nextRunDate(now: now)!),
    );
    return active;
  }

  Future<DonationReminder> upsertReminder(DonationReminder reminder) async {
    final now = DateTime.now();
    final nextRun = reminder.nextRunDate(now: now);
    final isNew = reminder.id.isEmpty;
    final normalized = reminder.copyWith(
      id: isNew ? 'demo_rem_${now.microsecondsSinceEpoch}' : reminder.id,
      userId: 'me',
      nextRunAt: nextRun,
      createdAt: reminder.createdAt ?? now,
      updatedAt: now,
    );
    final idx = reminders.indexWhere((r) => r.id == normalized.id);
    if (idx >= 0) {
      reminders[idx] = normalized;
    } else {
      reminders.insert(0, normalized);
    }
    await _persist();
    return normalized;
  }

  Future<void> toggleReminder(String id, bool enabled) async {
    final idx = reminders.indexWhere((r) => r.id == id);
    if (idx < 0) return;
    final r = reminders[idx];
    final updated = r.copyWith(
      enabled: enabled,
      updatedAt: DateTime.now(),
      nextRunAt: enabled ? r.nextRunDate() : r.nextRunAt,
    );
    reminders[idx] = updated;
    await _persist();
  }

  Future<void> deleteReminder(String id) async {
    reminders.removeWhere((r) => r.id == id);
    await _persist();
  }

  /// Preview / simulasikan pengiriman notifikasi pengingat.
  /// Mencegah trigger ganda pada menit yang sama & menandai `once` selesai.
  Future<void> triggerReminderPreview(String id) async {
    final idx = reminders.indexWhere((r) => r.id == id);
    if (idx < 0) throw StateError('Pengingat tidak ditemukan.');
    final r = reminders[idx];
    if (!r.enabled) {
      throw StateError('Aktifkan pengingat terlebih dahulu untuk mengirim preview.');
    }
    if (r.completed) {
      throw StateError('Pengingat sekali ini sudah selesai.');
    }
    final now = DateTime.now();
    if (!ReminderScheduler.canTriggerFor(r, now)) {
      throw StateError(
        'Pengingat ini baru saja dijalankan. Tunggu sebentar untuk mencegah duplikasi.',
      );
    }
    final body = r.campaignTitle.isNotEmpty
        ? 'Waktunya berdonasi untuk "${r.campaignTitle}" (${r.formattedTime}).'
        : (r.description.isNotEmpty
              ? r.description
              : 'Waktunya berbagi kebaikan sesuai jadwal ${r.formattedTime}.');
    _addNotification(
      type: 'donation_reminder',
      title: '⏰ ${r.title}',
      body: body,
    );
    final isOnce = r.frequency == ReminderFrequency.once;
    final updatedHistory = [now, ...r.history].take(15).toList();
    reminders[idx] = r.copyWith(
      lastRunAt: now,
      completed: isOnce,
      enabled: isOnce ? false : r.enabled,
      history: updatedHistory,
      updatedAt: now,
    );
    await _persist();
  }
}
