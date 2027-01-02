import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';

/// Detail satu transaksi donasi milik user (read-only dari koleksi `donations` Matthew).
class ImpactDonationEntry {
  final String id;
  final String targetType; // campaign | need
  final String targetId;
  final int amount;
  final String status;
  final bool isAnonymous;
  final DateTime? date;

  const ImpactDonationEntry({
    required this.id,
    required this.targetType,
    required this.targetId,
    required this.amount,
    required this.status,
    this.isAnonymous = false,
    this.date,
  });

  bool get isPaid => status == 'paid';

  factory ImpactDonationEntry.fromDoc(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final d = doc.data() ?? const <String, dynamic>{};
    final paidAt = d['paidAt'];
    final createdAt = d['createdAt'];
    return ImpactDonationEntry(
      id: doc.id,
      targetType: d['targetType'] as String? ?? 'campaign',
      targetId: d['targetId'] as String? ?? '',
      amount: (d['amount'] as num?)?.toInt() ?? 0,
      status: d['status'] as String? ?? 'pending',
      isAnonymous: d['isAnonymous'] == true,
      date: paidAt is Timestamp
          ? paidAt.toDate()
          : (createdAt is Timestamp ? createdAt.toDate() : null),
    );
  }
}

class MonthlyBarPoint {
  final String label;
  final int amount;

  const MonthlyBarPoint({required this.label, required this.amount});
}

/// Analitik lengkap Impact milik Bryan — seluruh angka murni dihitung dari donasi `paid`.
class ImpactAnalytics {
  final int totalAmount;
  final int paidCount;
  final int supportedCampaigns;
  final int supportedNeeds;
  final DateTime? firstDonationDate;
  final int totalDays;
  final int dailyStreak;
  final int longestStreak;
  final int monthlyStreak;
  final List<bool> weekDaysDone;
  final int weekDonationCount;
  final List<MonthlyBarPoint> lastSixMonths;
  final List<ImpactDonationEntry> history;

  /// XP deterministik dari donasi terverifikasi `paid` (tidak berasal dari input client).
  /// Rumus: 100 XP per donasi berhasil + 10 XP per Rp10.000 + bonus streak.
  final int derivedXp;
  final int level;
  final int xpIntoLevel;
  final int xpForNextLevel;

  const ImpactAnalytics({
    required this.totalAmount,
    required this.paidCount,
    required this.supportedCampaigns,
    required this.supportedNeeds,
    required this.firstDonationDate,
    required this.totalDays,
    required this.dailyStreak,
    required this.longestStreak,
    required this.monthlyStreak,
    required this.weekDaysDone,
    required this.weekDonationCount,
    required this.lastSixMonths,
    required this.history,
    required this.derivedXp,
    required this.level,
    required this.xpIntoLevel,
    required this.xpForNextLevel,
  });

  double get levelProgress =>
      xpForNextLevel <= 0 ? 0.0 : (xpIntoLevel / xpForNextLevel).clamp(0.0, 1.0);

  factory ImpactAnalytics.empty({DateTime? now}) => ImpactAnalytics(
    totalAmount: 0,
    paidCount: 0,
    supportedCampaigns: 0,
    supportedNeeds: 0,
    firstDonationDate: null,
    totalDays: 0,
    dailyStreak: 0,
    longestStreak: 0,
    monthlyStreak: 0,
    weekDaysDone: const [false, false, false, false, false, false, false],
    weekDonationCount: 0,
    lastSixMonths: _emptySixMonths(now ?? DateTime.now()),
    history: const [],
    derivedXp: 0,
    level: 1,
    xpIntoLevel: 0,
    xpForNextLevel: 500,
  );

  static List<MonthlyBarPoint> _emptySixMonths(DateTime now) {
    const names = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'Mei',
      'Jun',
      'Jul',
      'Agu',
      'Sep',
      'Okt',
      'Nov',
      'Des',
    ];
    final out = <MonthlyBarPoint>[];
    for (int i = 5; i >= 0; i--) {
      final m = DateTime(now.year, now.month - i, 1);
      out.add(MonthlyBarPoint(label: names[m.month - 1], amount: 0));
    }
    return out;
  }

  /// Hitung XP -> Level secara idempoten (500 XP per level bertingkat).
  static ({int level, int intoLevel, int needed}) computeLevel(int xp) {
    var remaining = xp < 0 ? 0 : xp;
    var level = 1;
    var needed = 500;
    while (remaining >= needed) {
      remaining -= needed;
      level++;
      needed = 500 + (level - 1) * 250;
    }
    return (level: level, intoLevel: remaining, needed: needed);
  }

  factory ImpactAnalytics.fromEntries(
    List<ImpactDonationEntry> rawEntries, {
    DateTime? now,
  }) {
    final ref = now ?? DateTime.now();
    final paid = rawEntries.where((e) => e.isPaid && e.amount > 0).toList();
    paid.sort(
      (a, b) => (b.date ?? DateTime(0)).compareTo(a.date ?? DateTime(0)),
    );

    if (paid.isEmpty) return ImpactAnalytics.empty(now: ref);

    final today = DateTime(ref.year, ref.month, ref.day);
    final weekStart = today.subtract(Duration(days: today.weekday - 1));
    final weekEnd = weekStart.add(const Duration(days: 6));

    int totalAmount = 0;
    DateTime? firstDate;
    final campaigns = <String>{};
    final needs = <String>{};
    final uniqueDays = <DateTime>{};
    final uniqueMonths = <DateTime>{};
    final weekDone = List<bool>.filled(7, false);
    int weekCount = 0;

    final monthSums = <DateTime, int>{};
    for (int i = 5; i >= 0; i--) {
      monthSums[DateTime(ref.year, ref.month - i, 1)] = 0;
    }

    for (final e in paid) {
      totalAmount += e.amount;
      if (e.targetId.isNotEmpty) {
        if (e.targetType == 'need') {
          needs.add(e.targetId);
        } else {
          campaigns.add(e.targetId);
        }
      }
      final d = e.date;
      if (d == null) continue;
      final day = DateTime(d.year, d.month, d.day);
      uniqueDays.add(day);
      final monthKey = DateTime(d.year, d.month, 1);
      uniqueMonths.add(monthKey);
      if (monthSums.containsKey(monthKey)) {
        monthSums[monthKey] = (monthSums[monthKey] ?? 0) + e.amount;
      }
      if (firstDate == null || d.isBefore(firstDate)) firstDate = d;
      if (!day.isBefore(weekStart) && !day.isAfter(weekEnd)) {
        weekDone[day.weekday - 1] = true;
        weekCount++;
      }
    }

    // Daily current streak (today or yesterday)
    int dailyStreak = 0;
    DateTime? cursor;
    if (uniqueDays.contains(today)) {
      cursor = today;
    } else {
      final yest = today.subtract(const Duration(days: 1));
      if (uniqueDays.contains(yest)) cursor = yest;
    }
    while (cursor != null && uniqueDays.contains(cursor)) {
      dailyStreak++;
      cursor = cursor.subtract(const Duration(days: 1));
    }

    // Longest daily streak
    final sortedDays = uniqueDays.toList()..sort();
    int longestStreak = 0;
    int run = 0;
    DateTime? prev;
    for (final day in sortedDays) {
      if (prev != null && day.difference(prev).inDays == 1) {
        run++;
      } else {
        run = 1;
      }
      if (run > longestStreak) longestStreak = run;
      prev = day;
    }

    // Monthly consistency streak (current month or previous month)
    int monthlyStreak = 0;
    final thisMonth = DateTime(ref.year, ref.month, 1);
    final lastMonth = DateTime(ref.year, ref.month - 1, 1);
    DateTime? mCursor = uniqueMonths.contains(thisMonth)
        ? thisMonth
        : (uniqueMonths.contains(lastMonth) ? lastMonth : null);
    while (mCursor != null && uniqueMonths.contains(mCursor)) {
      monthlyStreak++;
      mCursor = DateTime(mCursor.year, mCursor.month - 1, 1);
    }

    const names = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'Mei',
      'Jun',
      'Jul',
      'Agu',
      'Sep',
      'Okt',
      'Nov',
      'Des',
    ];
    final bars = monthSums.entries
        .map(
          (entry) => MonthlyBarPoint(
            label: names[entry.key.month - 1],
            amount: entry.value,
          ),
        )
        .toList();

    final xp = (paid.length * 100) + (totalAmount ~/ 1000) + (longestStreak * 20);
    final lvl = computeLevel(xp);

    return ImpactAnalytics(
      totalAmount: totalAmount,
      paidCount: paid.length,
      supportedCampaigns: campaigns.length,
      supportedNeeds: needs.length,
      firstDonationDate: firstDate,
      totalDays: uniqueDays.length,
      dailyStreak: dailyStreak,
      longestStreak: longestStreak,
      monthlyStreak: monthlyStreak,
      weekDaysDone: weekDone,
      weekDonationCount: weekCount,
      lastSixMonths: bars,
      history: paid,
      derivedXp: xp,
      level: lvl.level,
      xpIntoLevel: lvl.intoLevel,
      xpForNextLevel: lvl.needed,
    );
  }
}

class ImpactAnalyticsService {
  ImpactAnalyticsService({FirebaseFirestore? db, FirebaseAuth? auth})
    : _db = db ?? FirebaseFirestore.instance,
      _auth = auth ?? FirebaseAuth.instance;

  final FirebaseFirestore _db;
  final FirebaseAuth _auth;

  Stream<ImpactAnalytics> watchMyAnalytics() {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return Stream.value(ImpactAnalytics.empty());
    return _db
        .collection('donations')
        .where('userId', isEqualTo: uid)
        .snapshots()
        .map((snap) {
          final entries = snap.docs.map(ImpactDonationEntry.fromDoc).toList();
          return ImpactAnalytics.fromEntries(entries);
        });
  }
}

/// Bar chart ringan 6 bulan terakhir menggunakan CustomPaint (tanpa library eksternal).
class MonthlyDonationChart extends StatelessWidget {
  final List<MonthlyBarPoint> points;

  const MonthlyDonationChart({super.key, required this.points});

  @override
  Widget build(BuildContext context) {
    final maxVal = points.fold<int>(
      0,
      (prev, p) => p.amount > prev ? p.amount : prev,
    );
    return SizedBox(
      height: 150,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: points.map((p) {
          final ratio = maxVal <= 0 ? 0.0 : (p.amount / maxVal).clamp(0.0, 1.0);
          return Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (p.amount > 0)
                  Text(
                    '${(p.amount / 1000).round()}k',
                    style: TextStyle(
                      fontSize: 10,
                      color: context.colors.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                const SizedBox(height: 4),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 350),
                  width: 24,
                  height: (92 * ratio).clamp(6.0, 92.0),
                  decoration: BoxDecoration(
                    color: p.amount > 0
                        ? AppTheme.deepBlue
                        : context.colors.border,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  p.label,
                  style: TextStyle(
                    fontSize: 11,
                    color: context.colors.textSecondary,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
