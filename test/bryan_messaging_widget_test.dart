import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/features/bryan/messaging/bantu_kita_avatar.dart';
import 'package:myapp/features/bryan/messaging/demo_chat_detail_screen.dart';
import 'package:myapp/features/bryan/messaging/demo_messaging_fixtures.dart';
import 'package:myapp/features/bryan/messaging/donation_share_card.dart';
import 'package:myapp/l10n/app_language.dart';
import 'package:myapp/theme/app_theme.dart';

Widget _wrap(Widget child) => MaterialApp(
  theme: AppTheme.lightTheme,
  home: AppLanguage(code: 'id', child: child),
);

void main() {
  group('Demo fixtures & assets', () {
    test('tepat 3 contoh per kategori', () {
      expect(DemoMessagingFixtures.friends.length, 3);
      expect(DemoMessagingFixtures.communities.length, 3);
      expect(DemoMessagingFixtures.notifications.length, 3);
      expect(DemoMessagingFixtures.donationShares.length, 3);
      expect(DemoMessagingFixtures.buildConversations().length, 3);
    });

    test('seluruh asset gambar demo benar-benar ada di disk', () {
      final paths = [
        DemoMessagingFixtures.assetAditya,
        DemoMessagingFixtures.assetNadia,
        DemoMessagingFixtures.assetRizky,
        DemoMessagingFixtures.assetKasihBunda,
        DemoMessagingFixtures.assetRelawanSby,
        DemoMessagingFixtures.assetSahabatPendidikan,
        DemoMessagingFixtures.assetBerbagiKebaikan,
        DemoMessagingFixtures.assetPerlengkapanSekolah,
        DemoMessagingFixtures.assetPaketSembako,
        DemoMessagingFixtures.assetRenovasiKelas,
      ];
      for (final p in paths) {
        expect(File(p).existsSync(), isTrue, reason: 'Asset tidak ditemukan: $p');
      }
    });
  });

  group('BantuKitaAvatar', () {
    test('initialsOf akurat', () {
      expect(BantuKitaAvatar.initialsOf('Aditya Pratama'), 'AP');
      expect(BantuKitaAvatar.initialsOf('Bryan'), 'BR');
      expect(BantuKitaAvatar.initialsOf(''), '?');
    });

    testWidgets('render fallback inisial tanpa error jika URL kosong', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          const Scaffold(
            body: BantuKitaAvatar(name: 'Aditya Pratama', networkUrl: ''),
          ),
        ),
      );
      expect(find.text('AP'), findsOneWidget);
    });
  });

  group('DonationShareCard', () {
    testWidgets('menampilkan judul, progress, dan tombol Lihat Donasi', (
      tester,
    ) async {
      var tapped = false;
      await tester.pumpWidget(
        _wrap(
          Scaffold(
            body: DonationShareCard(
              shareType: 'campaign',
              targetId: 'camp_1',
              title: 'Bantuan Perlengkapan Sekolah',
              subtitle: 'Sahabat Pendidikan Anak',
              collected: 8500000,
              target: 12000000,
              onAction: () => tapped = true,
            ),
          ),
        ),
      );

      expect(find.text('Bantuan Perlengkapan Sekolah'), findsOneWidget);
      expect(find.text('Sahabat Pendidikan Anak'), findsOneWidget);
      expect(find.byType(LinearProgressIndicator), findsOneWidget);
      expect(find.text('Lihat Donasi'), findsOneWidget);

      await tester.tap(find.text('Lihat Donasi'));
      expect(tapped, isTrue);
    });
  });

  group('DemoChatDetailScreen & Controller', () {
    testWidgets('menampilkan pesan sesuai urutan & kartu donasi di chat panti', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1080, 2200);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final conv = DemoMessagingFixtures.buildConversations()[1]; // Kasih Bunda
      await tester.pumpWidget(
        _wrap(DemoChatDetailScreen(conversation: conv)),
      );
      await tester.pumpAndSettle();

      expect(find.text('Panti Asuhan Kasih Bunda'), findsOneWidget);
      expect(
        find.text(
          'Selamat siang! Terima kasih sudah menghubungi Panti Kasih Bunda.',
        ),
        findsOneWidget,
      );
      expect(find.text('Bantuan Perlengkapan Sekolah'), findsOneWidget);
      expect(find.text('Lihat Donasi'), findsOneWidget);
    });

    test('DemoMessagingController menambah pesan lokal & menandai dibaca', () {
      final ctrl = DemoMessagingController.instance;
      ctrl.conversations = DemoMessagingFixtures.buildConversations();
      final id = ctrl.conversations.first.id;
      final beforeCount = ctrl.conversations.first.messages.length;

      ctrl.markRead(id);
      expect(ctrl.conversations.first.unreadCount, 0);

      ctrl.sendText(id, 'Siap ketemu jam 09.00!');
      expect(ctrl.conversations.first.messages.length, beforeCount + 1);
      expect(
        ctrl.conversations.first.lastMessagePreview,
        'Siap ketemu jam 09.00!',
      );
    });
  });
}
