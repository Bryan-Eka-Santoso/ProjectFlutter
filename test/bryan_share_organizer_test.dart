import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/features/bryan/demo/demo_repository.dart';
import 'package:myapp/features/bryan/messaging/donation_share_card.dart';
import 'package:myapp/features/bryan/shared/donation_organizer_chat_button.dart';
import 'package:myapp/l10n/app_language.dart';
import 'package:myapp/models/chat_models.dart';
import 'package:myapp/theme/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

Widget _wrap(Widget child) => MaterialApp(
  theme: AppTheme.lightTheme,
  home: AppLanguage(code: 'id', child: child),
);

void main() {
  test('Direct chat ID is deterministic & prevents duplicate conversations', () {
    expect(
      ChatRoom.directChatId('uid_a', 'uid_b'),
      ChatRoom.directChatId('uid_b', 'uid_a'),
    );
  });

  testWidgets('DonationShareCard displays caption, description, funded badge, and CTA', (
    tester,
  ) async {
    var tapped = false;
    await tester.pumpWidget(
      _wrap(
        Scaffold(
          body: Center(
            child: DonationShareCard(
              shareType: 'campaign',
              targetId: 'camp_01',
              title: 'Bantuan Perlengkapan Sekolah',
              subtitle: 'Panti Asuhan Kasih Bunda',
              description: 'Tas, buku tulis, dan sepatu untuk anak asuh.',
              caption: 'Yuk teman-teman, kita bantu donasi ini!',
              senderName: 'Aditya Pratama',
              timestamp: '10:30',
              collected: 5000000,
              target: 5000000,
              onAction: () => tapped = true,
            ),
          ),
        ),
      ),
    );

    expect(find.text('Bantuan Perlengkapan Sekolah'), findsOneWidget);
    expect(find.text('Panti Asuhan Kasih Bunda'), findsOneWidget);
    expect(find.text('Tas, buku tulis, dan sepatu untuk anak asuh.'), findsOneWidget);
    expect(find.text('Yuk teman-teman, kita bantu donasi ini!'), findsOneWidget);
    expect(find.text('Tercapai'), findsOneWidget);
    expect(find.text('Aditya Pratama'), findsOneWidget);
    expect(find.text('10:30'), findsOneWidget);

    await tester.tap(find.text('Lihat Donasi'));
    expect(tapped, isTrue);
  });

  testWidgets('ShareDestinationSheet supports multi-select & optional caption in demo mode', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final repo = DemoRepository.instance;
    await repo.setDemoMode(true);
    await repo.resetDemoData();
    await tester.binding.setSurfaceSize(const Size(1080, 2200));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final beforeCount = repo.conversationById('demo_conv_08')!.messages.length;

    await tester.pumpWidget(
      _wrap(
        const Scaffold(
          body: Center(
            child: BantuKitaDonationShareButton(
              campaignId: 'demo_camp_01',
              title: 'Bantuan Perlengkapan Sekolah',
              organizer: 'Panti Asuhan Kasih Bunda',
            ),
          ),
        ),
      ),
    );

    // Buka bottom sheet Bagikan Donasi
    await tester.tap(find.byIcon(Icons.share_rounded));
    await tester.pumpAndSettle();

    expect(find.text('[DEMO] Bagikan Donasi'), findsOneWidget);
    expect(find.text('Bantuan Perlengkapan Sekolah'), findsOneWidget);

    // Cari & pilih Komunitas Relawan Surabaya
    await tester.enterText(
      find.widgetWithText(TextField, 'Cari teman atau komunitas...'),
      'Komunitas Relawan',
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Komunitas Relawan Surabaya'));
    await tester.pumpAndSettle();
    expect(find.text('Kirim (1)'), findsOneWidget);

    // Tulis caption opsional
    await tester.enterText(
      find.widgetWithText(TextField, 'Tambahkan pesan (opsional)...'),
      'Ayo ikut bantu teman-teman!',
    );
    await tester.pumpAndSettle();

    // Kirim
    await tester.tap(find.text('Kirim (1)'));
    await tester.pumpAndSettle();

    final afterMsgs = repo.conversationById('demo_conv_08')!.messages;
    expect(afterMsgs.length, beforeCount + 2);
    expect(
      afterMsgs.any((m) => m.messageType == 'donation_share'),
      isTrue,
    );
    expect(afterMsgs.last.text, 'Ayo ikut bantu teman-teman!');
  });

  test('Left community is excluded from activeConversations (cannot receive shares)', () async {
    SharedPreferences.setMockInitialValues({});
    final repo = DemoRepository.instance;
    await repo.setDemoMode(true);
    await repo.resetDemoData();

    await repo.leaveCommunity('demo_community_01');
    expect(
      repo.activeConversations.any((c) => c.communityId == 'demo_community_01'),
      isFalse,
    );
  });

  testWidgets('Sharing a community hides that same community from destinations', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final repo = DemoRepository.instance;
    await repo.setDemoMode(true);
    await repo.resetDemoData();
    await tester.binding.setSurfaceSize(const Size(1080, 2200));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      _wrap(
        Scaffold(
          body: Builder(
            builder: (context) => Center(
              child: ElevatedButton(
                onPressed: () => showShareDestinationSheet(
                  context,
                  targetType: 'community',
                  targetId: 'demo_community_01',
                  title: 'Komunitas Relawan Surabaya',
                  subtitle: 'Volunteer • 8 Anggota',
                ),
                child: const Text('Open Share'),
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open Share'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextField, 'Cari teman atau komunitas...'),
      'Komunitas Relawan Surabaya',
    );
    await tester.pumpAndSettle();

    // Tidak boleh ada Checkbox/ListTile tujuan untuk komunitas yang sama.
    expect(find.byType(ListTile), findsNothing);
  });
}
