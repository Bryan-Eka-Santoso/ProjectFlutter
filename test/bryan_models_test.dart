import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/features/bryan/achievements/achievements_module.dart';
import 'package:myapp/features/bryan/communities/community_models.dart';
import 'package:myapp/features/bryan/friends/friends_models.dart';
import 'package:myapp/features/bryan/impact/impact_analytics.dart';
import 'package:myapp/features/bryan/notifications/notification_prefs.dart';
import 'package:myapp/features/bryan/reminders/reminders_module.dart';
import 'package:myapp/features/bryan/social_profile/social_profile_models.dart';
import 'package:myapp/models/chat_models.dart';
import 'package:myapp/models/impact_summary.dart';
import 'package:myapp/models/notification_item.dart';

void main() {
  group('Chat models', () {
    test('directChatId deterministik dan simetris', () {
      expect(
        ChatRoom.directChatId('uid_b', 'uid_a'),
        ChatRoom.directChatId('uid_a', 'uid_b'),
      );
      expect(ChatRoom.directChatId('uid_b', 'uid_a'), 'direct_uid_a_uid_b');
    });

    test('otherMemberId mengembalikan lawan bicara untuk chat direct', () {
      const direct = ChatRoom(
        id: 'direct_a_b',
        type: 'direct',
        members: ['a', 'b'],
        title: 'Panti',
      );
      const group = ChatRoom(
        id: 'comm_1',
        type: 'community',
        members: ['a', 'b', 'c'],
        title: 'Relawan',
      );
      expect(direct.otherMemberId('a'), 'b');
      expect(direct.otherMemberId('b'), 'a');
      expect(direct.isMember('a'), isTrue);
      expect(direct.isMember('z'), isFalse);
      expect(group.otherMemberId('a'), isNull);
    });

    test('countUnreadMessages mengabaikan pesan sendiri dan sudah dibaca', () {
      const messages = [
        ChatMessage(id: '1', senderId: 'me', text: 'halo', readBy: ['me']),
        ChatMessage(id: '2', senderId: 'other', text: 'hai', readBy: ['other']),
        ChatMessage(
          id: '3',
          senderId: 'other',
          text: 'sudah dibaca',
          readBy: ['other', 'me'],
        ),
        ChatMessage(id: '4', senderId: 'other', text: 'baru', readBy: []),
      ];
      expect(countUnreadMessages(messages, 'me'), 2);
    });
  });

  group('Friends & Social Profile', () {
    test('FriendshipRecord canonicalId mencegah duplikat', () {
      expect(
        FriendshipRecord.canonicalId('z_uid', 'a_uid'),
        FriendshipRecord.canonicalId('a_uid', 'z_uid'),
      );
    });

    test('relationFor membedakan pending sent, received, dan accepted', () {
      const pending = FriendshipRecord(
        id: 'a_b',
        users: ['a', 'b'],
        requesterId: 'a',
        status: 'pending',
      );
      expect(pending.relationFor('a'), FriendshipStatus.pendingSent);
      expect(pending.relationFor('b'), FriendshipStatus.pendingReceived);
      const accepted = FriendshipRecord(
        id: 'a_b',
        users: ['a', 'b'],
        requesterId: 'a',
        status: 'accepted',
      );
      expect(accepted.relationFor('b'), FriendshipStatus.accepted);
    });

    test('BlockRecord canonicalId terarah', () {
      expect(BlockRecord.canonicalId('u1', 'u2'), 'u1_u2');
      expect(BlockRecord.canonicalId('u2', 'u1'), 'u2_u1');
    });

    test('SocialProfile copyWith mempertahankan nilai lain', () {
      const p = SocialProfile(uid: 'u1', username: 'bryan', bio: 'Halo');
      final next = p.copyWith(isPublic: false, bio: 'Baru');
      expect(next.username, 'bryan');
      expect(next.bio, 'Baru');
      expect(next.isPublic, isFalse);
    });
  });

  group('Community roles', () {
    test('permission matrix Owner/Admin/Moderator/Member', () {
      expect(CommunityRole.owner.canManageRoles, isTrue);
      expect(CommunityRole.admin.canManageRoles, isFalse);
      expect(CommunityRole.admin.canManageMembers, isTrue);
      expect(CommunityRole.moderator.canModerate, isTrue);
      expect(CommunityRole.moderator.canManageMembers, isFalse);
      expect(CommunityRole.member.canModerate, isFalse);
      expect(CommunityRole.member.canPostAnnouncement, isFalse);
    });
  });

  group('Notification Center helpers', () {
    test('formatRelativeTime ID/EN', () {
      final now = DateTime(2027, 1, 2, 12, 0);
      expect(
        formatRelativeTime(now.subtract(const Duration(seconds: 20)), now: now),
        'Baru saja',
      );
      expect(
        formatRelativeTime(
          now.subtract(const Duration(minutes: 15)),
          now: now,
          isEnglish: true,
        ),
        '15m ago',
      );
      expect(
        formatRelativeTime(now.subtract(const Duration(days: 1)), now: now),
        'Kemarin',
      );
    });

    test('notificationDateGroup mengelompokkan Hari Ini / Kemarin / Lebih Lama', () {
      final now = DateTime(2027, 1, 2, 15, 0);
      expect(notificationDateGroup(DateTime(2027, 1, 2, 9, 0), now: now), 'Hari Ini');
      expect(notificationDateGroup(DateTime(2027, 1, 1, 20, 0), now: now), 'Kemarin');
      expect(notificationDateGroup(DateTime(2026, 12, 20), now: now), 'Lebih Lama');
    });

    test('notificationCategory memetakan tipe ke kategori', () {
      expect(notificationCategory('donation_success'), 'donations');
      expect(notificationCategory('friend_request'), 'friends');
      expect(notificationCategory('community_role'), 'communities');
      expect(notificationCategory('achievement_unlocked'), 'gamification');
      expect(notificationCategory('new_message'), 'messaging');
      expect(notificationCategory('announcement'), 'system');
    });

    test('NotificationItem.isAnnouncement akurat', () {
      const ann = NotificationItem(
        id: '1',
        userId: 'u1',
        type: 'announcement',
        title: 'Info',
        body: 'Maintenance',
        read: false,
      );
      expect(ann.isAnnouncement, isTrue);
    });
  });

  group('ImpactSummary & ImpactAnalytics', () {
    test('ImpactSummary kosong ketika tidak ada donasi paid', () {
      final summary = ImpactSummary.fromDonations([
        UserDonationRecord(
          id: 'd1',
          amount: 50000,
          status: 'pending',
          date: DateTime(2027, 1, 2),
        ),
      ], now: DateTime(2027, 1, 2));
      expect(summary.totalAmount, 0);
      expect(summary.currentStreak, 0);
    });

    test('ImpactAnalytics menghitung daily/longest/monthly streak, XP, dan exclude pending', () {
      final now = DateTime(2027, 1, 2, 10, 0);
      final stats = ImpactAnalytics.fromEntries([
        ImpactDonationEntry(
          id: '1',
          targetType: 'campaign',
          targetId: 'c1',
          amount: 100000,
          status: 'paid',
          date: DateTime(2027, 1, 2, 8, 0),
        ),
        ImpactDonationEntry(
          id: '2',
          targetType: 'campaign',
          targetId: 'c1',
          amount: 50000,
          status: 'paid',
          date: DateTime(2027, 1, 1, 8, 0),
        ),
        ImpactDonationEntry(
          id: '3',
          targetType: 'need',
          targetId: 'n1',
          amount: 50000,
          status: 'paid',
          date: DateTime(2026, 12, 15, 8, 0),
        ),
        ImpactDonationEntry(
          id: '4',
          targetType: 'campaign',
          targetId: 'c2',
          amount: 999999,
          status: 'pending', // harus diabaikan
          date: DateTime(2026, 12, 31, 8, 0),
        ),
        ImpactDonationEntry(
          id: '5',
          targetType: 'campaign',
          targetId: 'c3',
          amount: 500000,
          status: 'failed', // harus diabaikan
          date: DateTime(2026, 11, 20, 8, 0),
        ),
      ], now: now);

      expect(stats.totalAmount, 200000);
      expect(stats.paidCount, 3);
      expect(stats.supportedCampaigns, 1);
      expect(stats.supportedNeeds, 1);
      expect(stats.dailyStreak, 2);
      expect(stats.longestStreak, 2);
      expect(stats.monthlyStreak, 2); // Jan 2027 & Des 2026
      expect(stats.lastSixMonths.length, 6);
      expect(stats.derivedXp, 3 * 100 + 200 + 2 * 20); // 540
      expect(stats.level, 2);
    });

    test('Achievements membuka badge donasi & streak, tetapi volunteer tetap terkunci', () {
      final stats = ImpactAnalytics.fromEntries([
        ImpactDonationEntry(
          id: '1',
          targetType: 'campaign',
          targetId: 'c1',
          amount: 100000,
          status: 'paid',
          date: DateTime(2027, 1, 2),
        ),
        ImpactDonationEntry(
          id: '2',
          targetType: 'campaign',
          targetId: 'c1',
          amount: 100000,
          status: 'paid',
          date: DateTime(2027, 1, 1),
        ),
      ], now: DateTime(2027, 1, 2));

      final list = evaluateAchievements(stats);
      expect(
        list.firstWhere((b) => b.id == 'first_donation').unlocked,
        isTrue,
      );
      expect(
        list.firstWhere((b) => b.id == 'streak_1').unlocked,
        isTrue,
      );
      expect(
        list.firstWhere((b) => b.id == 'verified_volunteer').unlocked,
        isFalse,
      );
    });
  });

  group('Reminders', () {
    test('formattedTime menambahkan leading zero', () {
      const r = DonationReminder(
        id: '1',
        userId: 'u1',
        title: 'Sedekah Pagi',
        frequency: ReminderFrequency.weekly,
        timeHour: 7,
        timeMinute: 5,
      );
      expect(r.formattedTime, '07:05 WIB');
    });
  });
}
