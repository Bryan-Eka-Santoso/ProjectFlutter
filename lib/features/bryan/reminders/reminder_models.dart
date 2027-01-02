import 'package:cloud_firestore/cloud_firestore.dart';

/// Frekuensi pengingat donasi yang didukung modul Bryan.
enum ReminderFrequency { once, daily, weekly, monthly, yearly, custom }

/// Perilaku tanggal tidak tersedia (mis. 29/30/31 di Februari, atau 29 Feb non-kabisat).
enum MonthlyOverflowPolicy { lastDay, skip }

/// Satuan interval untuk frekuensi `custom`.
enum CustomIntervalUnit { days, weeks, months }

/// Model pengingat donasi lengkap & backward-compatible dengan dokumen
/// `donation_reminders/{id}` yang sudah ada.
///
/// Catatan penting: Pengingat hanya berupa jadwal notifikasi — TIDAK pernah
/// melakukan auto-payment atau memotong saldo donatur.
class DonationReminder {
  final String id;
  final String userId;
  final String title;
  final String description;
  final String campaignTitle;
  final ReminderFrequency frequency;

  /// Hari terpilih untuk `weekly` / `custom` (`1` = Senin .. `7` = Minggu).
  final List<int> selectedWeekdays;

  /// Tanggal dalam bulan (`1..31`) untuk `monthly` & `yearly`.
  final int dayOfMonth;

  /// Bulan (`1..12`) untuk `yearly`.
  final int monthOfYear;

  /// Penanganan tanggal 29–31 yang tidak tersedia pada bulan/tahun tertentu.
  final MonthlyOverflowPolicy monthlyOverflow;

  /// Tanggal spesifik untuk pengingat `once`.
  final DateTime? onceDate;

  /// Interval pengulangan untuk `custom` (>= 1).
  final int customInterval;

  /// Satuan interval untuk `custom`.
  final CustomIntervalUnit customUnit;

  /// Rentang opsional untuk `custom`.
  final DateTime? startDate;
  final DateTime? endDate;

  /// Jam 24h (default `00:00`).
  final int timeHour;
  final int timeMinute;
  final String timezone;
  final bool enabled;
  final bool completed;
  final DateTime? nextRunAt;
  final DateTime? lastRunAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final List<DateTime> history;

  const DonationReminder({
    required this.id,
    required this.userId,
    required this.title,
    this.description = '',
    this.campaignTitle = '',
    this.frequency = ReminderFrequency.weekly,
    this.selectedWeekdays = const [],
    this.dayOfMonth = 1,
    this.monthOfYear = 1,
    this.monthlyOverflow = MonthlyOverflowPolicy.lastDay,
    this.onceDate,
    this.customInterval = 2,
    this.customUnit = CustomIntervalUnit.weeks,
    this.startDate,
    this.endDate,
    this.timeHour = 0,
    this.timeMinute = 0,
    this.timezone = 'WIB',
    this.enabled = true,
    this.completed = false,
    this.nextRunAt,
    this.lastRunAt,
    this.createdAt,
    this.updatedAt,
    this.history = const [],
  });

  // Alias kompatibilitas dengan kode lama
  int get hour => timeHour;
  int get minute => timeMinute;

  String get formattedTime =>
      '${timeHour.toString().padLeft(2, '0')}:${timeMinute.toString().padLeft(2, '0')} $timezone';

  String get frequencyLabel => switch (frequency) {
    ReminderFrequency.once => 'Sekali',
    ReminderFrequency.daily => 'Harian',
    ReminderFrequency.weekly => 'Mingguan',
    ReminderFrequency.monthly => 'Bulanan',
    ReminderFrequency.yearly => 'Tahunan',
    ReminderFrequency.custom => 'Custom',
  };

  String get scheduleSummary {
    switch (frequency) {
      case ReminderFrequency.once:
        final d = onceDate;
        if (d == null) return 'Sekali • $formattedTime';
        return '${_fmtDate(d)} • $formattedTime';
      case ReminderFrequency.daily:
        return 'Setiap hari • $formattedTime';
      case ReminderFrequency.weekly:
        final days = _weekdayListLabel(selectedWeekdays);
        return days.isEmpty
            ? 'Mingguan • $formattedTime'
            : 'Setiap $days • $formattedTime';
      case ReminderFrequency.monthly:
        final overflowNote = dayOfMonth >= 29
            ? (monthlyOverflow == MonthlyOverflowPolicy.lastDay
                  ? ' (akhir bulan jika tdk ada)'
                  : ' (lewati jika tdk ada)')
            : '';
        return 'Tanggal $dayOfMonth$overflowNote • $formattedTime';
      case ReminderFrequency.yearly:
        final mName = monthNames[monthOfYear.clamp(1, 12) - 1];
        final leapNote = (monthOfYear == 2 && dayOfMonth == 29)
            ? (monthlyOverflow == MonthlyOverflowPolicy.lastDay
                  ? ' (28 Feb di non-kabisat)'
                  : ' (hanya tahun kabisat)')
            : '';
        return 'Setiap $dayOfMonth $mName$leapNote • $formattedTime';
      case ReminderFrequency.custom:
        final unitLabel = switch (customUnit) {
          CustomIntervalUnit.days => 'hari',
          CustomIntervalUnit.weeks => 'minggu',
          CustomIntervalUnit.months => 'bulan',
        };
        final dayPart =
            customUnit == CustomIntervalUnit.weeks &&
                selectedWeekdays.isNotEmpty
            ? ' (${_weekdayListLabel(selectedWeekdays)})'
            : '';
        return 'Setiap $customInterval $unitLabel$dayPart • $formattedTime';
    }
  }

  /// Hitung jadwal berikutnya secara deterministik berdasarkan konfigurasi.
  List<DateTime> nextOccurrences({int count = 3, DateTime? now}) {
    if (completed || !enabled) return const [];
    return ReminderScheduler.calculateNext(this, count: count, now: now);
  }

  DateTime? nextRunDate({DateTime? now}) {
    final list = nextOccurrences(count: 1, now: now);
    return list.isEmpty ? null : list.first;
  }

  DonationReminder copyWith({
    String? id,
    String? userId,
    String? title,
    String? description,
    String? campaignTitle,
    ReminderFrequency? frequency,
    List<int>? selectedWeekdays,
    int? dayOfMonth,
    int? monthOfYear,
    MonthlyOverflowPolicy? monthlyOverflow,
    DateTime? onceDate,
    bool clearOnceDate = false,
    int? customInterval,
    CustomIntervalUnit? customUnit,
    DateTime? startDate,
    bool clearStartDate = false,
    DateTime? endDate,
    bool clearEndDate = false,
    int? timeHour,
    int? timeMinute,
    String? timezone,
    bool? enabled,
    bool? completed,
    DateTime? nextRunAt,
    DateTime? lastRunAt,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<DateTime>? history,
  }) => DonationReminder(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    title: title ?? this.title,
    description: description ?? this.description,
    campaignTitle: campaignTitle ?? this.campaignTitle,
    frequency: frequency ?? this.frequency,
    selectedWeekdays: selectedWeekdays ?? this.selectedWeekdays,
    dayOfMonth: dayOfMonth ?? this.dayOfMonth,
    monthOfYear: monthOfYear ?? this.monthOfYear,
    monthlyOverflow: monthlyOverflow ?? this.monthlyOverflow,
    onceDate: clearOnceDate ? null : (onceDate ?? this.onceDate),
    customInterval: customInterval ?? this.customInterval,
    customUnit: customUnit ?? this.customUnit,
    startDate: clearStartDate ? null : (startDate ?? this.startDate),
    endDate: clearEndDate ? null : (endDate ?? this.endDate),
    timeHour: timeHour ?? this.timeHour,
    timeMinute: timeMinute ?? this.timeMinute,
    timezone: timezone ?? this.timezone,
    enabled: enabled ?? this.enabled,
    completed: completed ?? this.completed,
    nextRunAt: nextRunAt ?? this.nextRunAt,
    lastRunAt: lastRunAt ?? this.lastRunAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    history: history ?? this.history,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'userId': userId,
    'title': title,
    'description': description,
    'campaignTitle': campaignTitle,
    'frequency': frequency.name,
    'selectedWeekdays': selectedWeekdays,
    'dayOfMonth': dayOfMonth,
    'monthOfYear': monthOfYear,
    'monthlyOverflow': monthlyOverflow.name,
    'onceDate': onceDate?.toIso8601String(),
    'customInterval': customInterval,
    'customUnit': customUnit.name,
    'startDate': startDate?.toIso8601String(),
    'endDate': endDate?.toIso8601String(),
    'timeHour': timeHour,
    'timeMinute': timeMinute,
    'timezone': timezone,
    'enabled': enabled,
    'completed': completed,
    'nextRunAt': nextRunAt?.toIso8601String(),
    'lastRunAt': lastRunAt?.toIso8601String(),
    'createdAt': createdAt?.toIso8601String(),
    'updatedAt': updatedAt?.toIso8601String(),
    'history': history.map((d) => d.toIso8601String()).toList(),
  };

  factory DonationReminder.fromJson(Map<String, dynamic> d) => DonationReminder(
    id: d['id'] as String? ?? '',
    userId: d['userId'] as String? ?? '',
    title: d['title'] as String? ?? 'Pengingat Donasi',
    description: d['description'] as String? ?? '',
    campaignTitle: d['campaignTitle'] as String? ?? '',
    frequency: _parseFreq(d['frequency'] as String?),
    selectedWeekdays: _parseIntList(d['selectedWeekdays']),
    dayOfMonth: ((d['dayOfMonth'] as num?)?.toInt() ?? 1).clamp(1, 31),
    monthOfYear: ((d['monthOfYear'] as num?)?.toInt() ?? 1).clamp(1, 12),
    monthlyOverflow: d['monthlyOverflow'] == 'skip'
        ? MonthlyOverflowPolicy.skip
        : MonthlyOverflowPolicy.lastDay,
    onceDate: _parseIso(d['onceDate']),
    customInterval: ((d['customInterval'] as num?)?.toInt() ?? 2).clamp(1, 365),
    customUnit: _parseUnit(d['customUnit'] as String?),
    startDate: _parseIso(d['startDate']),
    endDate: _parseIso(d['endDate']),
    timeHour: ((d['timeHour'] ?? d['hour']) as num?)?.toInt().clamp(0, 23) ?? 0,
    timeMinute:
        ((d['timeMinute'] ?? d['minute']) as num?)?.toInt().clamp(0, 59) ?? 0,
    timezone: d['timezone'] as String? ?? 'WIB',
    enabled: d['enabled'] != false,
    completed: d['completed'] == true,
    nextRunAt: _parseIso(d['nextRunAt']),
    lastRunAt: _parseIso(d['lastRunAt']),
    createdAt: _parseIso(d['createdAt']),
    updatedAt: _parseIso(d['updatedAt']),
    history: d['history'] is List
        ? (d['history'] as List)
              .map(_parseIso)
              .whereType<DateTime>()
              .toList()
        : const [],
  );

  factory DonationReminder.fromDoc(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final d = doc.data() ?? const <String, dynamic>{};
    return DonationReminder(
      id: doc.id,
      userId: d['userId'] as String? ?? '',
      title: d['title'] as String? ?? 'Pengingat Donasi',
      description: d['description'] as String? ?? '',
      campaignTitle: d['campaignTitle'] as String? ?? '',
      frequency: _parseFreq(d['frequency'] as String?),
      selectedWeekdays: _parseIntList(d['selectedWeekdays']),
      dayOfMonth: ((d['dayOfMonth'] as num?)?.toInt() ?? 1).clamp(1, 31),
      monthOfYear: ((d['monthOfYear'] as num?)?.toInt() ?? 1).clamp(1, 12),
      monthlyOverflow: d['monthlyOverflow'] == 'skip'
          ? MonthlyOverflowPolicy.skip
          : MonthlyOverflowPolicy.lastDay,
      onceDate: _parseTs(d['onceDate']),
      customInterval: ((d['customInterval'] as num?)?.toInt() ?? 2).clamp(1, 365),
      customUnit: _parseUnit(d['customUnit'] as String?),
      startDate: _parseTs(d['startDate']),
      endDate: _parseTs(d['endDate']),
      timeHour: ((d['timeHour'] ?? d['hour']) as num?)?.toInt().clamp(0, 23) ?? 0,
      timeMinute:
          ((d['timeMinute'] ?? d['minute']) as num?)?.toInt().clamp(0, 59) ?? 0,
      timezone: d['timezone'] as String? ?? 'WIB',
      enabled: d['enabled'] != false,
      completed: d['completed'] == true,
      nextRunAt: _parseTs(d['nextRunAt']),
      lastRunAt: _parseTs(d['lastRunAt']),
      createdAt: _parseTs(d['createdAt']),
      updatedAt: _parseTs(d['updatedAt']),
      history: d['history'] is List
          ? (d['history'] as List)
                .map(_parseTs)
                .whereType<DateTime>()
                .toList()
          : const [],
    );
  }

  Map<String, dynamic> toFirestoreMap({required DateTime? computedNextRun}) => {
    'userId': userId,
    'title': title.trim().isEmpty ? 'Pengingat Donasi' : title.trim(),
    'description': description.trim(),
    'campaignTitle': campaignTitle.trim(),
    'frequency': frequency.name,
    'selectedWeekdays': [...selectedWeekdays]..sort(),
    'dayOfMonth': dayOfMonth.clamp(1, 31),
    'monthOfYear': monthOfYear.clamp(1, 12),
    'monthlyOverflow': monthlyOverflow.name,
    'onceDate': onceDate == null ? null : Timestamp.fromDate(onceDate!),
    'customInterval': customInterval.clamp(1, 365),
    'customUnit': customUnit.name,
    'startDate': startDate == null ? null : Timestamp.fromDate(startDate!),
    'endDate': endDate == null ? null : Timestamp.fromDate(endDate!),
    'timeHour': timeHour.clamp(0, 23),
    'timeMinute': timeMinute.clamp(0, 59),
    // Keep legacy fields synced for backward compatibility
    'hour': timeHour.clamp(0, 23),
    'minute': timeMinute.clamp(0, 59),
    'timezone': timezone,
    'enabled': enabled,
    'completed': completed,
    'nextRunAt':
        computedNextRun == null ? null : Timestamp.fromDate(computedNextRun),
    'updatedAt': FieldValue.serverTimestamp(),
  };

  static const List<String> weekdayShort = [
    'Sen',
    'Sel',
    'Rab',
    'Kam',
    'Jum',
    'Sab',
    'Min',
  ];

  static const List<String> weekdayFull = [
    'Senin',
    'Selasa',
    'Rabu',
    'Kamis',
    'Jumat',
    'Sabtu',
    'Minggu',
  ];

  static const List<String> monthNames = [
    'Januari',
    'Februari',
    'Maret',
    'April',
    'Mei',
    'Juni',
    'Juli',
    'Agustus',
    'September',
    'Oktober',
    'November',
    'Desember',
  ];

  static String formatScheduleDateTime(DateTime dt, {String timezone = 'WIB'}) {
    final dayName = weekdayFull[dt.weekday - 1];
    final mName = monthNames[dt.month - 1];
    final hh = dt.hour.toString().padLeft(2, '0');
    final mm = dt.minute.toString().padLeft(2, '0');
    return '$dayName, ${dt.day} $mName ${dt.year} • $hh:$mm $timezone';
  }

  static String _fmtDate(DateTime dt) =>
      '${dt.day} ${monthNames[dt.month - 1]} ${dt.year}';

  static String _weekdayListLabel(List<int> weekdays) {
    final sorted = weekdays.where((d) => d >= 1 && d <= 7).toSet().toList()
      ..sort();
    return sorted.map((d) => weekdayFull[d - 1]).join(', ');
  }

  static ReminderFrequency _parseFreq(String? raw) {
    return ReminderFrequency.values.firstWhere(
      (e) => e.name == raw,
      orElse: () => ReminderFrequency.weekly,
    );
  }

  static CustomIntervalUnit _parseUnit(String? raw) {
    return CustomIntervalUnit.values.firstWhere(
      (e) => e.name == raw,
      orElse: () => CustomIntervalUnit.weeks,
    );
  }

  static List<int> _parseIntList(dynamic raw) {
    if (raw is! List) return const [];
    return raw
        .map((e) => e is num ? e.toInt() : int.tryParse('$e'))
        .whereType<int>()
        .where((d) => d >= 1 && d <= 7)
        .toSet()
        .toList()
      ..sort();
  }

  static DateTime? _parseIso(dynamic raw) {
    if (raw is String && raw.isNotEmpty) return DateTime.tryParse(raw);
    return null;
  }

  static DateTime? _parseTs(dynamic raw) {
    if (raw is Timestamp) return raw.toDate();
    if (raw is String && raw.isNotEmpty) return DateTime.tryParse(raw);
    return null;
  }
}

/// Mesin kalkulasi jadwal pengingat donasi yang mendukung 6 frekuensi lengkap.
class ReminderScheduler {
  ReminderScheduler._();

  static bool isLeapYear(int year) =>
      (year % 4 == 0 && year % 100 != 0) || (year % 400 == 0);

  static int daysInMonth(int year, int month) {
    if (month == 2) return isLeapYear(year) ? 29 : 28;
    const lengths = [31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31];
    return lengths[(month - 1).clamp(0, 11)];
  }

  /// Cegah duplikasi notifikasi untuk slot jadwal yang sama (toleransi 1 menit).
  static bool canTriggerFor(DonationReminder r, DateTime scheduledAt) {
    if (!r.enabled || r.completed) return false;
    final last = r.lastRunAt;
    if (last == null) return true;
    return scheduledAt.difference(last).abs() >= const Duration(minutes: 1);
  }

  static List<DateTime> calculateNext(
    DonationReminder r, {
    int count = 3,
    DateTime? now,
  }) {
    if (count <= 0) return const [];
    final ref = now ?? DateTime.now();
    final endLimit = r.endDate == null
        ? null
        : DateTime(r.endDate!.year, r.endDate!.month, r.endDate!.day, 23, 59, 59);
    final results = <DateTime>[];

    bool withinBounds(DateTime dt) {
      if (!dt.isAfter(ref)) return false;
      if (endLimit != null && dt.isAfter(endLimit)) return false;
      if (r.startDate != null) {
        final s = DateTime(r.startDate!.year, r.startDate!.month, r.startDate!.day);
        if (dt.isBefore(s)) return false;
      }
      return true;
    }

    switch (r.frequency) {
      case ReminderFrequency.once:
        final d = r.onceDate;
        if (d == null) return const [];
        final dt = DateTime(d.year, d.month, d.day, r.timeHour, r.timeMinute);
        if (dt.isAfter(ref)) results.add(dt);
        break;

      case ReminderFrequency.daily:
        var cursor = DateTime(ref.year, ref.month, ref.day, r.timeHour, r.timeMinute);
        if (!cursor.isAfter(ref)) {
          cursor = cursor.add(const Duration(days: 1));
        }
        for (int i = 0; i < count; i++) {
          if (withinBounds(cursor)) results.add(cursor);
          cursor = cursor.add(const Duration(days: 1));
        }
        break;

      case ReminderFrequency.weekly:
        final weekdays = r.selectedWeekdays.isEmpty
            ? <int>[DateTime.friday]
            : (r.selectedWeekdays.toSet().toList()..sort());
        var cursor = DateTime(ref.year, ref.month, ref.day, r.timeHour, r.timeMinute);
        for (int i = 0; i < 366 && results.length < count; i++) {
          if (weekdays.contains(cursor.weekday) && withinBounds(cursor)) {
            results.add(cursor);
          }
          cursor = DateTime(
            cursor.year,
            cursor.month,
            cursor.day + 1,
            r.timeHour,
            r.timeMinute,
          );
        }
        break;

      case ReminderFrequency.monthly:
        var year = ref.year;
        var month = ref.month;
        for (int i = 0; i < 60 && results.length < count; i++) {
          final maxDay = daysInMonth(year, month);
          int? targetDay;
          if (r.dayOfMonth <= maxDay) {
            targetDay = r.dayOfMonth;
          } else if (r.monthlyOverflow == MonthlyOverflowPolicy.lastDay) {
            targetDay = maxDay;
          }
          if (targetDay != null) {
            final dt = DateTime(year, month, targetDay, r.timeHour, r.timeMinute);
            if (withinBounds(dt)) results.add(dt);
          }
          month++;
          if (month > 12) {
            month = 1;
            year++;
          }
        }
        break;

      case ReminderFrequency.yearly:
        final m = r.monthOfYear.clamp(1, 12);
        for (int offset = 0; offset < 20 && results.length < count; offset++) {
          final y = ref.year + offset;
          final maxDay = daysInMonth(y, m);
          int? targetDay;
          if (r.dayOfMonth <= maxDay) {
            targetDay = r.dayOfMonth;
          } else if (r.monthlyOverflow == MonthlyOverflowPolicy.lastDay) {
            targetDay = maxDay;
          }
          if (targetDay != null) {
            final dt = DateTime(y, m, targetDay, r.timeHour, r.timeMinute);
            if (withinBounds(dt)) results.add(dt);
          }
        }
        break;

      case ReminderFrequency.custom:
        final interval = r.customInterval < 1 ? 1 : r.customInterval;
        final anchorBase = r.startDate ?? ref;
        final anchor = DateTime(
          anchorBase.year,
          anchorBase.month,
          anchorBase.day,
          r.timeHour,
          r.timeMinute,
        );
        if (r.customUnit == CustomIntervalUnit.days) {
          var cursor = anchor;
          int guard = 0;
          while (!cursor.isAfter(ref) && guard < 2000) {
            cursor = DateTime(
              cursor.year,
              cursor.month,
              cursor.day + interval,
              r.timeHour,
              r.timeMinute,
            );
            guard++;
          }
          for (int i = 0; i < count; i++) {
            if (endLimit != null && cursor.isAfter(endLimit)) break;
            if (withinBounds(cursor)) results.add(cursor);
            cursor = DateTime(
              cursor.year,
              cursor.month,
              cursor.day + interval,
              r.timeHour,
              r.timeMinute,
            );
          }
        } else if (r.customUnit == CustomIntervalUnit.weeks) {
          final weekdays = r.selectedWeekdays.isEmpty
              ? <int>[anchor.weekday]
              : (r.selectedWeekdays.toSet().toList()..sort());
          final weekStart = anchor.subtract(Duration(days: anchor.weekday - 1));
          for (int w = 0; w < 200 && results.length < count; w++) {
            final base = DateTime(
              weekStart.year,
              weekStart.month,
              weekStart.day + (w * interval * 7),
              r.timeHour,
              r.timeMinute,
            );
            if (endLimit != null && base.isAfter(endLimit)) break;
            for (final wd in weekdays) {
              final dt = DateTime(
                base.year,
                base.month,
                base.day + (wd - 1),
                r.timeHour,
                r.timeMinute,
              );
              if (withinBounds(dt)) {
                results.add(dt);
                if (results.length >= count) break;
              }
            }
          }
        } else {
          // Custom every N months
          var year = anchor.year;
          var month = anchor.month;
          final day = anchor.day;
          for (int i = 0; i < 120 && results.length < count; i++) {
            final maxDay = daysInMonth(year, month);
            final targetDay = day <= maxDay
                ? day
                : (r.monthlyOverflow == MonthlyOverflowPolicy.lastDay
                      ? maxDay
                      : null);
            if (targetDay != null) {
              final dt = DateTime(year, month, targetDay, r.timeHour, r.timeMinute);
              if (endLimit != null && dt.isAfter(endLimit)) break;
              if (withinBounds(dt)) results.add(dt);
            }
            month += interval;
            while (month > 12) {
              month -= 12;
              year++;
            }
          }
        }
        break;
    }

    return results;
  }
}
