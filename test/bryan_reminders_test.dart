import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/features/bryan/demo/demo_repository.dart';
import 'package:myapp/features/bryan/notifications/notification_prefs.dart';
import 'package:myapp/features/bryan/reminders/reminders_module.dart';
import 'package:myapp/l10n/app_language.dart';
import 'package:myapp/theme/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

Widget _wrap(Widget child) => MaterialApp(
  theme: AppTheme.lightTheme,
  home: AppLanguage(code: 'id', child: child),
);

void main() {
  group('ReminderScheduler (all 6 frequencies)', () {
    test('Once: future returns 1 item, past returns empty', () {
      final now = DateTime(2027, 1, 2, 10, 0);
      final future = DonationReminder(
        id: 'r1',
        userId: 'u1',
        title: 'Donasi Sekali',
        frequency: ReminderFrequency.once,
        onceDate: DateTime(2027, 1, 10),
        timeHour: 8,
        timeMinute: 0,
      );
      expect(future.nextOccurrences(count: 3, now: now), [
        DateTime(2027, 1, 10, 8, 0),
      ]);

      final past = future.copyWith(onceDate: DateTime(2027, 1, 1));
      expect(past.nextOccurrences(count: 3, now: now), isEmpty);
    });

    test('Daily: default 00:00 rolls to tomorrow when already past', () {
      final now = DateTime(2027, 1, 2, 10, 0);
      const r = DonationReminder(
        id: 'r2',
        userId: 'u1',
        title: 'Harian',
        frequency: ReminderFrequency.daily,
      );
      expect(r.timeHour, 0);
      expect(r.timeMinute, 0);
      expect(r.nextOccurrences(count: 3, now: now), [
        DateTime(2027, 1, 3, 0, 0),
        DateTime(2027, 1, 4, 0, 0),
        DateTime(2027, 1, 5, 0, 0),
      ]);
    });

    test('Weekly multi-day: Senin & Kamis 19:30', () {
      // 2027-01-02 is Saturday
      final now = DateTime(2027, 1, 2, 10, 0);
      const r = DonationReminder(
        id: 'r3',
        userId: 'u1',
        title: 'Senin Kamis',
        frequency: ReminderFrequency.weekly,
        selectedWeekdays: [DateTime.monday, DateTime.thursday],
        timeHour: 19,
        timeMinute: 30,
      );
      expect(r.nextOccurrences(count: 3, now: now), [
        DateTime(2027, 1, 4, 19, 30), // Monday
        DateTime(2027, 1, 7, 19, 30), // Thursday
        DateTime(2027, 1, 11, 19, 30), // Next Monday
      ]);
    });

    test('Monthly day 31: lastDay fallback vs skip policy', () {
      final now = DateTime(2027, 1, 31, 21, 0); // 2027 is non-leap
      const lastDay = DonationReminder(
        id: 'r4',
        userId: 'u1',
        title: 'Tutup Bulan',
        frequency: ReminderFrequency.monthly,
        dayOfMonth: 31,
        monthlyOverflow: MonthlyOverflowPolicy.lastDay,
        timeHour: 20,
        timeMinute: 0,
      );
      expect(lastDay.nextOccurrences(count: 3, now: now), [
        DateTime(2027, 2, 28, 20, 0),
        DateTime(2027, 3, 31, 20, 0),
        DateTime(2027, 4, 30, 20, 0),
      ]);

      final skip = lastDay.copyWith(monthlyOverflow: MonthlyOverflowPolicy.skip);
      expect(skip.nextOccurrences(count: 3, now: now), [
        DateTime(2027, 3, 31, 20, 0),
        DateTime(2027, 5, 31, 20, 0),
        DateTime(2027, 7, 31, 20, 0),
      ]);
    });

    test('Yearly Feb 29: leap year vs non-leap year handling', () {
      final now = DateTime(2027, 1, 1, 0, 0);
      const lastDay = DonationReminder(
        id: 'r5',
        userId: 'u1',
        title: 'Kabisat',
        frequency: ReminderFrequency.yearly,
        monthOfYear: 2,
        dayOfMonth: 29,
        monthlyOverflow: MonthlyOverflowPolicy.lastDay,
        timeHour: 8,
        timeMinute: 0,
      );
      expect(lastDay.nextOccurrences(count: 3, now: now), [
        DateTime(2027, 2, 28, 8, 0),
        DateTime(2028, 2, 29, 8, 0),
        DateTime(2029, 2, 28, 8, 0),
      ]);

      final skip = lastDay.copyWith(monthlyOverflow: MonthlyOverflowPolicy.skip);
      expect(skip.nextOccurrences(count: 2, now: now), [
        DateTime(2028, 2, 29, 8, 0),
        DateTime(2032, 2, 29, 8, 0),
      ]);
    });

    test('Custom: every 2 weeks on Saturday with endDate bound', () {
      final now = DateTime(2027, 1, 2, 9, 0); // Saturday
      final r = DonationReminder(
        id: 'r6',
        userId: 'u1',
        title: 'Dua Mingguan',
        frequency: ReminderFrequency.custom,
        customInterval: 2,
        customUnit: CustomIntervalUnit.weeks,
        selectedWeekdays: const [DateTime.saturday],
        startDate: DateTime(2027, 1, 2),
        endDate: DateTime(2027, 1, 20),
        timeHour: 10,
        timeMinute: 30,
      );
      expect(r.nextOccurrences(count: 3, now: now), [
        DateTime(2027, 1, 2, 10, 30),
        DateTime(2027, 1, 16, 10, 30),
      ]);
    });

    test('Duplicate trigger prevention within 1 minute & notification category', () {
      final ts = DateTime(2027, 1, 2, 10, 0);
      final r = DonationReminder(
        id: 'dup',
        userId: 'u1',
        title: 'Test',
        lastRunAt: ts,
      );
      expect(
        ReminderScheduler.canTriggerFor(r, ts.add(const Duration(seconds: 30))),
        isFalse,
      );
      expect(
        ReminderScheduler.canTriggerFor(r, ts.add(const Duration(minutes: 2))),
        isTrue,
      );
      expect(notificationCategory('donation_reminder'), 'reminders');
    });
  });

  group('DemoRepository Reminders CRUD & Persistence', () {
    late DemoRepository repo;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      repo = DemoRepository.instance;
      await repo.setDemoMode(true);
      await repo.resetDemoData();
    });

    test('Seeds 6 exact reminders & supports create/edit/toggle/preview/delete/reset', () async {
      expect(repo.reminders.length, 6);
      expect(repo.reminders[0].timeHour, 0);
      expect(repo.reminders[0].timeMinute, 0);
      expect(repo.reminders[1].selectedWeekdays, [DateTime.friday]);
      expect(repo.reminders[2].selectedWeekdays, [DateTime.monday, DateTime.thursday]);
      expect(repo.reminders[3].dayOfMonth, 1);
      expect(repo.reminders[4].dayOfMonth, 31);
      expect(repo.reminders[4].monthlyOverflow, MonthlyOverflowPolicy.lastDay);
      expect(repo.reminders[5].customInterval, 2);
      expect(repo.reminders[5].customUnit, CustomIntervalUnit.weeks);

      final notifBefore = repo.notifications.length;
      await repo.triggerReminderPreview('demo_rem_02');
      expect(repo.notifications.length, notifBefore + 1);
      expect(repo.notifications.first.type, 'donation_reminder');

      // Duplicate within 1 minute blocked
      await expectLater(
        () => repo.triggerReminderPreview('demo_rem_02'),
        throwsStateError,
      );

      // Disable blocks preview
      await repo.toggleReminder('demo_rem_01', false);
      await expectLater(
        () => repo.triggerReminderPreview('demo_rem_01'),
        throwsStateError,
      );

      // Once marks completed on preview
      final created = await repo.upsertReminder(
        DonationReminder(
          id: '',
          userId: 'me',
          title: 'Sekali Saja',
          frequency: ReminderFrequency.once,
          onceDate: DateTime.now().add(const Duration(days: 2)),
          timeHour: 8,
          timeMinute: 0,
        ),
      );
      expect(repo.reminders.length, 7);
      await repo.triggerReminderPreview(created.id);
      expect(repo.reminderById(created.id)!.completed, isTrue);
      expect(repo.reminderById(created.id)!.enabled, isFalse);

      await repo.deleteReminder(created.id);
      expect(repo.reminders.length, 6);

      await repo.resetDemoData();
      expect(repo.reminders.length, 6);
    });
  });

  group('Reminders Widget Tests', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      await DemoRepository.instance.setDemoMode(true);
      await DemoRepository.instance.resetDemoData();
    });

    testWidgets('RemindersScreen lists demo reminders and opens Detail with 3 next runs', (
      tester,
    ) async {
      await tester.binding.setSurfaceSize(const Size(1080, 2200));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(_wrap(const RemindersScreen()));
      await tester.pumpAndSettle();

      expect(find.text('Sedekah Subuh Harian'), findsOneWidget);
      expect(find.text('Jumat Berbagi'), findsOneWidget);
      expect(find.text('Tambah Pengingat'), findsOneWidget);

      await tester.tap(find.text('Jumat Berbagi'));
      await tester.pumpAndSettle();
      expect(find.byType(ReminderDetailScreen), findsOneWidget);
      expect(find.text('3 Jadwal Berikutnya'), findsOneWidget);
      expect(find.text('Preview Notifikasi'), findsOneWidget);
    });

    testWidgets('ReminderFormScreen validates empty weekly weekdays', (
      tester,
    ) async {
      await tester.binding.setSurfaceSize(const Size(1080, 2200));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(_wrap(const ReminderFormScreen(isDemo: true)));
      await tester.pumpAndSettle();

      // Enter title
      await tester.enterText(
        find.byType(TextFormField).first,
        'Tes Validasi Mingguan',
      );
      // Unselect default Friday chip
      await tester.tap(find.widgetWithText(FilterChip, 'Jum'));
      await tester.pumpAndSettle();

      // Scroll to save button and tap
      await tester.ensureVisible(find.text('Simpan Pengingat'));
      await tester.tap(find.text('Simpan Pengingat'));
      await tester.pumpAndSettle();

      expect(
        find.text('Pilih minimal 1 hari untuk pengingat mingguan.'),
        findsOneWidget,
      );
    });
  });
}
