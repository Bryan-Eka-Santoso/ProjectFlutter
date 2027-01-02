import 'package:cloud_firestore/cloud_firestore.dart';

/// Ringkasan satu dokumen donasi untuk perhitungan Dampak Kebaikan.
class UserDonationRecord {
  final String id;
  final int amount;
  final String status;
  final DateTime? date;

  const UserDonationRecord({
    required this.id,
    required this.amount,
    required this.status,
    required this.date,
  });

  bool get isPaid => status == 'paid';

  factory UserDonationRecord.fromDoc(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data() ?? const <String, dynamic>{};
    final paidAt = data['paidAt'];
    final createdAt = data['createdAt'];
    final rawDate = paidAt is Timestamp
        ? paidAt.toDate()
        : (createdAt is Timestamp ? createdAt.toDate() : null);
    return UserDonationRecord(
      id: doc.id,
      amount: (data['amount'] as num?)?.toInt() ?? 0,
      status: data['status'] as String? ?? 'pending',
      date: rawDate,
    );
  }
}

/// Hasil perhitungan dampak donasi milik user.
class ImpactSummary {
  final int totalAmount;
  final int donationCount;
  final DateTime? firstDonationDate;
  final int totalDays;
  final int currentStreak;

  /// Index 0 = Senin, ..., 6 = Minggu pada minggu berjalan.
  final List<bool> weekDaysDone;
  final int weekDonationCount;

  const ImpactSummary({
    required this.totalAmount,
    required this.donationCount,
    required this.firstDonationDate,
    required this.totalDays,
    required this.currentStreak,
    required this.weekDaysDone,
    required this.weekDonationCount,
  });

  factory ImpactSummary.empty() => const ImpactSummary(
    totalAmount: 0,
    donationCount: 0,
    firstDonationDate: null,
    totalDays: 0,
    currentStreak: 0,
    weekDaysDone: [false, false, false, false, false, false, false],
    weekDonationCount: 0,
  );

  /// Hitung seluruh statistik hanya dari donasi berstatus `paid`.
  factory ImpactSummary.fromDonations(
    List<UserDonationRecord> records, {
    DateTime? now,
  }) {
    final paid = records.where((r) => r.isPaid && r.amount > 0).toList();
    if (paid.isEmpty) return ImpactSummary.empty();

    int totalAmount = 0;
    DateTime? firstDate;
    final uniqueDays = <DateTime>{};

    final refNow = now ?? DateTime.now();
    final today = DateTime(refNow.year, refNow.month, refNow.day);
    // weekday: 1 = Senin ... 7 = Minggu
    final weekStart = today.subtract(Duration(days: today.weekday - 1));
    final weekEnd = weekStart.add(const Duration(days: 6));
    final weekDaysDone = List<bool>.filled(7, false);
    int weekDonationCount = 0;

    for (final item in paid) {
      totalAmount += item.amount;
      final d = item.date;
      if (d == null) continue;
      final day = DateTime(d.year, d.month, d.day);
      uniqueDays.add(day);
      if (firstDate == null || d.isBefore(firstDate)) {
        firstDate = d;
      }
      if (!day.isBefore(weekStart) && !day.isAfter(weekEnd)) {
        weekDaysDone[day.weekday - 1] = true;
        weekDonationCount++;
      }
    }

    // Streak dihitung mundur mulai hari ini; kalau hari ini belum donasi,
    // tetap hitung streak aktif yang berakhir kemarin.
    int streak = 0;
    DateTime? cursor;
    if (uniqueDays.contains(today)) {
      cursor = today;
    } else {
      final yesterday = today.subtract(const Duration(days: 1));
      if (uniqueDays.contains(yesterday)) {
        cursor = yesterday;
      }
    }
    while (cursor != null && uniqueDays.contains(cursor)) {
      streak++;
      cursor = cursor.subtract(const Duration(days: 1));
    }

    return ImpactSummary(
      totalAmount: totalAmount,
      donationCount: paid.length,
      firstDonationDate: firstDate,
      totalDays: uniqueDays.length,
      currentStreak: streak,
      weekDaysDone: weekDaysDone,
      weekDonationCount: weekDonationCount,
    );
  }
}
