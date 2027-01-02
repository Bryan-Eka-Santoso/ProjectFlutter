import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/features/bryan/demo/demo_models.dart';
import 'package:myapp/features/bryan/demo/demo_repository.dart';
import 'package:myapp/features/bryan/demo/screens/demo_chat_screen.dart';
import 'package:myapp/features/bryan/demo/screens/demo_communities_view.dart';
import 'package:myapp/l10n/app_language.dart';
import 'package:myapp/theme/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

Widget _wrap(Widget child) => MaterialApp(
  theme: AppTheme.lightTheme,
  home: AppLanguage(code: 'id', child: child),
);

void main() {
  late DemoRepository repo;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    repo = DemoRepository.instance;
    await repo.resetDemoData();
  });

  group('Initial Seed Counts', () {
    test('12 users, 4 friends, 4 incoming, 4 outgoing', () {
      expect(repo.peopleUsers.length, 12);
      expect(repo.organizationUsers.length, 2);
      expect(repo.usersByRelation(DemoFriendRelation.friend).length, 4);
      expect(repo.usersByRelation(DemoFriendRelation.incomingRequest).length, 4);
      expect(repo.usersByRelation(DemoFriendRelation.outgoingRequest).length, 4);
    });

    test('10 conversations, each with 6-12 messages', () {
      expect(repo.conversations.length, 10);
      for (final c in repo.conversations) {
        expect(c.messages.length, inInclusiveRange(6, 12), reason: c.title);
      }
    });

    test('6 demo campaigns, 5 communities, 10 notifications', () {
      expect(repo.campaigns.length, 6);
      expect(repo.communities.length, 5);
      expect(repo.notifications.length, 10);
      // Dynamic member counts match spec
      expect(repo.communityById('demo_community_01')!.memberCount, 8);
      expect(repo.communityById('demo_community_02')!.memberCount, 6);
      expect(repo.communityById('demo_community_03')!.memberCount, 5);
      expect(repo.communityById('demo_community_04')!.memberCount, 4);
      expect(repo.communityById('demo_community_05')!.memberCount, 3);
      // Community 3 has 3 incoming join requests
      expect(
        repo.communityById('demo_community_03')!.joinRequestUserIds.length,
        3,
      );
    });
  });

  group('Interactive Friends CRUD', () {
    test('accept, reject, cancel, remove, block, unblock', () async {
      // Accept Salsabila (incoming)
      await repo.acceptFriendRequest('demo_user_04');
      expect(repo.relationOf('demo_user_04'), DemoFriendRelation.friend);
      expect(repo.usersByRelation(DemoFriendRelation.friend).length, 5);
      expect(repo.usersByRelation(DemoFriendRelation.incomingRequest).length, 3);

      // Reject Kevin (incoming)
      await repo.rejectFriendRequest('demo_user_05');
      expect(repo.relationOf('demo_user_05'), DemoFriendRelation.none);

      // Cancel Dimas (outgoing)
      await repo.cancelFriendRequest('demo_user_07');
      expect(repo.relationOf('demo_user_07'), DemoFriendRelation.none);

      // Remove Aditya (friend)
      await repo.removeFriend('demo_user_01');
      expect(repo.relationOf('demo_user_01'), DemoFriendRelation.none);
      // Chat history preserved
      expect(repo.conversationById('demo_conv_01')!.messages.isNotEmpty, isTrue);

      // Block Nadia -> cannot send friend request or message
      await repo.blockUser('demo_user_02');
      expect(repo.relationOf('demo_user_02'), DemoFriendRelation.blocked);
      await expectLater(
        () => repo.sendFriendRequest('demo_user_02'),
        throwsStateError,
      );
      await expectLater(
        () => repo.sendTextMessage('demo_conv_02', 'hai'),
        throwsStateError,
      );

      // Unblock Nadia
      await repo.unblockUser('demo_user_02');
      expect(repo.relationOf('demo_user_02'), DemoFriendRelation.none);
    });
  });

  group('Interactive Messaging CRUD', () {
    test('send, react, delete, markRead, and preview formatting', () async {
      final before = repo.conversationById('demo_conv_01')!.messages.length;
      await repo.sendTextMessage('demo_conv_01', 'Siap jam 09.00!');
      final conv = repo.conversationById('demo_conv_01')!;
      expect(conv.messages.length, before + 1);
      expect(conv.lastMessagePreview, 'Siap jam 09.00!');

      final sent = conv.messages.last;
      await repo.toggleReaction(conv.id, sent.id, '❤️');
      expect(sent.reactions['❤️'], contains('me'));
      await repo.deleteMessage(conv.id, sent.id);
      expect(conv.messages.length, before);

      await repo.markConversationRead('demo_conv_01');
      expect(conv.unreadCount, 0);

      await repo.sendImageMessage(
        'demo_conv_01',
        'assets/demo/donations/paket_sembako.jpg',
      );
      expect(conv.lastMessagePreview, '📷 Foto');

      await repo.sendDonationShare('demo_conv_01', 'demo_camp_01');
      expect(conv.lastMessagePreview, '❤️ Membagikan campaign donasi');
    });
  });

  group('Interactive Community CRUD & Permissions', () {
    test('Leave & rejoin public community updates count & active inbox', () async {
      await repo.leaveCommunity('demo_community_01');
      final comm = repo.communityById('demo_community_01')!;
      expect(comm.isJoined, isFalse);
      expect(comm.memberCount, 7);
      expect(
        repo.activeConversations.any((c) => c.id == 'demo_conv_08'),
        isFalse,
      );
      await expectLater(
        () => repo.sendTextMessage('demo_conv_08', 'test'),
        throwsStateError,
      );

      final joined = await repo.joinOrRequestCommunity('demo_community_01');
      expect(joined, isTrue);
      expect(comm.isJoined, isTrue);
      expect(comm.memberCount, 8);
    });

    test('Private community join request -> pending -> cancel', () async {
      final joined = await repo.joinOrRequestCommunity('demo_community_05');
      expect(joined, isFalse);
      expect(
        repo.communityById('demo_community_05')!.myJoinRequestPending,
        isTrue,
      );
      await repo.cancelJoinRequest('demo_community_05');
      expect(
        repo.communityById('demo_community_05')!.myJoinRequestPending,
        isFalse,
      );
    });

    test('Owner actions on Community 3: approve, promote, remove, transfer', () async {
      // Owner cannot leave before transfer
      await expectLater(
        () => repo.leaveCommunity('demo_community_03'),
        throwsStateError,
      );

      // Approve Jessica
      await repo.approveJoinRequest('demo_community_03', 'demo_user_12');
      final c3 = repo.communityById('demo_community_03')!;
      expect(c3.memberCount, 6);
      expect(c3.joinRequestUserIds.contains('demo_user_12'), isFalse);

      // Promote Dimas to Admin
      await repo.setMemberRole(
        'demo_community_03',
        'demo_user_07',
        DemoCommRole.admin,
      );
      expect(
        c3.members.firstWhere((m) => m.userId == 'demo_user_07').role,
        DemoCommRole.admin,
      );

      // Remove Olivia
      await repo.removeMember('demo_community_03', 'demo_user_08');
      expect(c3.memberCount, 5);

      // Transfer ownership -> now I can leave
      await repo.transferOwnership('demo_community_03', 'demo_user_05');
      expect(c3.myRole, DemoCommRole.admin);
      await repo.leaveCommunity('demo_community_03');
      expect(c3.isJoined, isFalse);
    });

    test('Create community & reset demo data', () async {
      final created = await repo.createCommunity(
        name: 'Relawan Test',
        description: 'Komunitas baru',
        category: 'Volunteer',
        isPrivate: false,
        rules: 'Rukun',
      );
      expect(created.memberCount, 1);
      expect(created.myRole, DemoCommRole.owner);
      expect(repo.communities.length, 6);

      await repo.resetDemoData();
      expect(repo.communities.length, 5);
      expect(repo.communityById('demo_community_01')!.memberCount, 8);
    });
  });

  group('Widget test DemoCommunityDetailScreen', () {
    testWidgets('menampilkan header dinamis, tabs, dan dialog Leave Community', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(const DemoCommunityDetailScreen(communityId: 'demo_community_01')),
      );
      await tester.pumpAndSettle();

      expect(find.text('Komunitas Relawan Surabaya'), findsWidgets);
      expect(find.textContaining('8 Anggota'), findsWidgets);
      expect(find.text('Anggota'), findsOneWidget);

      await tester.tap(find.text('Anggota'));
      await tester.pumpAndSettle();
      expect(find.text('Aditya Pratama'), findsOneWidget);
      expect(find.text('Nadia Putri'), findsOneWidget);
      expect(find.text('Rizky Saputra'), findsOneWidget);
      // Pastikan raw UID tidak pernah ditampilkan sebagai nama anggota.
      expect(find.text('demo_user_01'), findsNothing);
      expect(find.text('demo_user_02'), findsNothing);
      expect(find.textContaining('Owner: Aditya Pratama'), findsOneWidget);
    });

    testWidgets('Tap header chat komunitas membuka detail grup spesifik & Back kembali ke chat', (
      tester,
    ) async {
      await tester.binding.setSurfaceSize(const Size(1080, 2200));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        _wrap(const DemoChatScreen(conversationId: 'demo_conv_08')),
      );
      await tester.pumpAndSettle();

      // Pastikan berada di DemoChatScreen Komunitas Relawan Surabaya
      expect(find.byType(DemoChatScreen), findsOneWidget);
      expect(find.text('Komunitas Relawan Surabaya'), findsOneWidget);

      // Tap nama komunitas pada header AppBar
      await tester.tap(find.text('Komunitas Relawan Surabaya'));
      await tester.pumpAndSettle();

      // Harus membuka DemoCommunityDetailScreen (bukan Explore!)
      expect(find.byType(DemoCommunityDetailScreen), findsOneWidget);
      expect(find.text('Komunitas Relawan Surabaya'), findsWidgets);
      expect(find.text('Diskusi'), findsOneWidget);
      expect(find.text('Anggota'), findsOneWidget);

      // Back harus kembali ke DemoChatScreen
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.byType(DemoChatScreen), findsOneWidget);
      expect(find.byType(DemoCommunityDetailScreen), findsNothing);
    });
  });
}
