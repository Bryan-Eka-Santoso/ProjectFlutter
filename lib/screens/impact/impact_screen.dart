import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../features/bryan/achievements/achievements_module.dart';
import '../../features/bryan/impact/impact_analytics.dart';
import '../../l10n/app_language.dart';
import '../../models/orphanage.dart' show dateLabel, rupiah;
import '../../providers/auth_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';

/// Impact Dashboard lengkap: total donasi `paid`, streak harian & bulanan,
/// longest streak, XP/level, grafik 6 bulan, lencana pencapaian, & riwayat donasi.
class ImpactScreen extends StatefulWidget {
  const ImpactScreen({super.key});

  @override
  State<ImpactScreen> createState() => _ImpactScreenState();
}

class _ImpactScreenState extends State<ImpactScreen> {
  final _service = ImpactAnalyticsService();
  late Stream<ImpactAnalytics> _stream;
  String? _lastUid;
  bool _hideTotal = false;

  @override
  void initState() {
    super.initState();
    _stream = _service.watchMyAnalytics();
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    if (auth.uid != _lastUid) {
      _lastUid = auth.uid;
      _stream = _service.watchMyAnalytics();
    }

    final days = context.isEnglish
        ? ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun']
        : ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'];

    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('Dampak Kebaikanmu', 'Your Kindness Impact')),
        actions: [
          IconButton(
            tooltip: context.tr('Pengingat Donasi', 'Donation Reminders'),
            onPressed: () => Navigator.pushNamed(context, '/reminders'),
            icon: const Icon(Icons.alarm_rounded),
          ),
        ],
      ),
      body: auth.uid == null
          ? Center(
              child: Text(
                context.tr(
                  'Silakan login untuk melihat dampak donasimu.',
                  'Please sign in to see your donation impact.',
                ),
                style: TextStyle(color: context.colors.textSecondary),
              ),
            )
          : StreamBuilder<ImpactAnalytics>(
              stream: _stream,
              builder: (context, snap) {
                if (snap.hasError) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        context.tr(
                          'Gagal memuat data dampak: ${snap.error}',
                          'Failed to load impact data: ${snap.error}',
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                }
                if (snap.connectionState == ConnectionState.waiting &&
                    !snap.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final stats = snap.data ?? ImpactAnalytics.empty();
                final badges = evaluateAchievements(stats);
                final unlockedCount = badges.where((b) => b.unlocked).length;
                final subtitle = stats.paidCount == 0
                    ? context.tr(
                        'Belum ada donasi berhasil. Yuk mulai kebaikan pertamamu!',
                        'No paid donations yet. Start your first act of kindness!',
                      )
                    : context.tr(
                        '${stats.paidCount} donasi tersalurkan • ${stats.supportedCampaigns} kampanye & ${stats.supportedNeeds} kebutuhan panti',
                        '${stats.paidCount} donations delivered • ${stats.supportedCampaigns} campaigns & ${stats.supportedNeeds} needs',
                      );

                return ListView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
                  children: [
                    // Hero Impact + Level Card
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: AppTheme.headerGradient,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  '${context.tr('Halo', 'Hi')}, ${auth.user?.firstName ?? ''}!',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white24,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  'Level ${stats.level}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            subtitle,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.92),
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            context.tr(
                              'Total donasimu (status: lunas)',
                              'Total paid donations',
                            ),
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                _hideTotal
                                    ? 'Rp••••••••••'
                                    : rupiah(stats.totalAmount),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              IconButton(
                                onPressed: () =>
                                    setState(() => _hideTotal = !_hideTotal),
                                icon: Icon(
                                  _hideTotal
                                      ? Icons.visibility_off_rounded
                                      : Icons.visibility_rounded,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: LinearProgressIndicator(
                              value: stats.levelProgress,
                              minHeight: 7,
                              backgroundColor: Colors.white24,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${stats.derivedXp} XP • ${stats.xpIntoLevel}/${stats.xpForNextLevel} ${context.tr('menuju Level', 'to Level')} ${stats.level + 1}',
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Metrics grid
                    Row(
                      children: [
                        Expanded(
                          child: _StatCard(
                            icon: Icons.local_fire_department_rounded,
                            label: context.tr('Streak Harian', 'Daily Streak'),
                            value: context.tr(
                              '${stats.dailyStreak} hari',
                              '${stats.dailyStreak} days',
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _StatCard(
                            icon: Icons.military_tech_rounded,
                            label: context.tr(
                              'Streak Terlama',
                              'Longest Streak',
                            ),
                            value: context.tr(
                              '${stats.longestStreak} hari',
                              '${stats.longestStreak} days',
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: _StatCard(
                            icon: Icons.calendar_month_rounded,
                            label: context.tr(
                              'Konsistensi Bulanan',
                              'Monthly Streak',
                            ),
                            value: context.tr(
                              '${stats.monthlyStreak} bulan',
                              '${stats.monthlyStreak} mos',
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _StatCard(
                            icon: Icons.emoji_events_rounded,
                            label: context.tr('Lencana', 'Badges'),
                            value: '$unlockedCount/${badges.length}',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Kalender Kebaikan Mingguan
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              context.tr(
                                'Kalender Kebaikanmu',
                                'Your Kindness Calendar',
                              ),
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              stats.weekDonationCount == 0
                                  ? context.tr(
                                      'Minggu ini kamu belum berdonasi.',
                                      'No donations yet this week.',
                                    )
                                  : context.tr(
                                      'Minggu ini kamu sudah berdonasi ${stats.weekDonationCount} kali!',
                                      'You donated ${stats.weekDonationCount} times this week!',
                                    ),
                              style: TextStyle(
                                fontSize: 12,
                                color: context.colors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 14),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: List.generate(days.length, (index) {
                                final done = stats.weekDaysDone[index];
                                return Column(
                                  children: [
                                    Text(
                                      days[index],
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: context.colors.textSecondary,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    CircleAvatar(
                                      radius: 15,
                                      backgroundColor: done
                                          ? AppTheme.deepBlue
                                          : context.colors.softBlue,
                                      child: Icon(
                                        done
                                            ? Icons.check_rounded
                                            : Icons.circle_outlined,
                                        size: 15,
                                        color: done
                                            ? Colors.white
                                            : context.colors.textSecondary,
                                      ),
                                    ),
                                  ],
                                );
                              }),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Grafik 6 bulan terakhir
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              context.tr(
                                'Tren Donasi 6 Bulan Terakhir',
                                '6-Month Donation Trend',
                              ),
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 12),
                            MonthlyDonationChart(points: stats.lastSixMonths),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Shortcut Achievements & Reminders
                    SectionHeader(
                      title: context.tr('Pencapaian', 'Achievements'),
                      actionText: context.tr('Lihat Semua', 'See All'),
                      onAction: () =>
                          Navigator.pushNamed(context, '/achievements'),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 96,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: badges.take(5).length,
                        separatorBuilder: (_, _) => const SizedBox(width: 8),
                        itemBuilder: (_, i) {
                          final b = badges[i];
                          return SizedBox(
                            width: 112,
                            child: Card(
                              color: b.unlocked
                                  ? context.colors.softBlue
                                  : context.colors.surface,
                              child: InkWell(
                                borderRadius: BorderRadius.circular(14),
                                onTap: () => Navigator.pushNamed(
                                  context,
                                  '/achievements',
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(10),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        b.icon,
                                        color: b.unlocked
                                            ? AppTheme.deepBlue
                                            : context.colors.textSecondary,
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        context.tr(b.titleId, b.titleEn),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: () =>
                          Navigator.pushNamed(context, '/reminders'),
                      icon: const Icon(Icons.alarm_rounded),
                      label: Text(
                        context.tr(
                          'Atur Pengingat Donasi',
                          'Manage Donation Reminders',
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Riwayat Donasi Lunas (read-only dari Matthew)
                    SectionHeader(
                      title: context.tr(
                        'Riwayat Donasi Berhasil',
                        'Paid Donation History',
                      ),
                    ),
                    const SizedBox(height: 8),
                    if (stats.history.isEmpty)
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Text(
                            context.tr(
                              'Riwayat donasi berhasil akan muncul di sini setelah transaksi terkonfirmasi.',
                              'Your confirmed donations will appear here.',
                            ),
                            style: TextStyle(
                              fontSize: 13,
                              color: context.colors.textSecondary,
                            ),
                          ),
                        ),
                      )
                    else
                      ...stats.history.take(15).map(
                        (e) => Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: context.colors.softBlue,
                              child: Icon(
                                e.targetType == 'need'
                                    ? Icons.inventory_2_outlined
                                    : Icons.volunteer_activism_outlined,
                                color: AppTheme.deepBlue,
                              ),
                            ),
                            title: Text(
                              rupiah(e.amount),
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            subtitle: Text(
                              '${e.targetType == 'need' ? 'Kebutuhan Panti' : 'Kampanye'} • ${dateLabel(e.date)}',
                            ),
                            trailing: const Icon(
                              Icons.check_circle_rounded,
                              color: AppTheme.success,
                              size: 18,
                            ),
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: AppTheme.deepBlue, size: 22),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: context.colors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
