import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../l10n/app_language.dart';
import '../../../providers/auth_provider.dart';
import '../../../theme/app_theme.dart';
import '../impact/impact_analytics.dart';
import '../shared/bryan_widgets.dart';

enum AchievementCategory { donation, streak, social, volunteer }

class AchievementDefinition {
  final String id;
  final String titleId;
  final String titleEn;
  final String descId;
  final String descEn;
  final AchievementCategory category;
  final IconData icon;
  final int xpReward;
  final bool unlocked;
  final double progress; // 0..1

  const AchievementDefinition({
    required this.id,
    required this.titleId,
    required this.titleEn,
    required this.descId,
    required this.descEn,
    required this.category,
    required this.icon,
    required this.xpReward,
    required this.unlocked,
    required this.progress,
  });
}

/// Evaluasi pencapaian secara deterministik dari data terverifikasi (`donations` paid).
/// Volunteer badges sengaja terkunci hingga ada bukti aktivitas terverifikasi.
List<AchievementDefinition> evaluateAchievements(ImpactAnalytics stats) {
  double ratio(int current, int target) =>
      target <= 0 ? 0.0 : (current / target).clamp(0.0, 1.0);

  return [
    // Donation
    AchievementDefinition(
      id: 'first_donation',
      titleId: 'Donasi Pertama',
      titleEn: 'First Donation',
      descId: 'Selesaikan 1 donasi berhasil.',
      descEn: 'Complete 1 paid donation.',
      category: AchievementCategory.donation,
      icon: Icons.favorite_rounded,
      xpReward: 100,
      unlocked: stats.paidCount >= 1,
      progress: ratio(stats.paidCount, 1),
    ),
    AchievementDefinition(
      id: 'donations_5',
      titleId: 'Dermawan Pemula',
      titleEn: '5 Donations',
      descId: 'Capai 5 kali donasi berhasil.',
      descEn: 'Reach 5 paid donations.',
      category: AchievementCategory.donation,
      icon: Icons.volunteer_activism_rounded,
      xpReward: 200,
      unlocked: stats.paidCount >= 5,
      progress: ratio(stats.paidCount, 5),
    ),
    AchievementDefinition(
      id: 'donations_10',
      titleId: 'Sahabat Kebaikan',
      titleEn: '10 Donations',
      descId: 'Capai 10 kali donasi berhasil.',
      descEn: 'Reach 10 paid donations.',
      category: AchievementCategory.donation,
      icon: Icons.star_rounded,
      xpReward: 350,
      unlocked: stats.paidCount >= 10,
      progress: ratio(stats.paidCount, 10),
    ),
    AchievementDefinition(
      id: 'donations_25',
      titleId: 'Pahlawan Sosial',
      titleEn: '25 Donations',
      descId: 'Capai 25 kali donasi berhasil.',
      descEn: 'Reach 25 paid donations.',
      category: AchievementCategory.donation,
      icon: Icons.workspace_premium_rounded,
      xpReward: 600,
      unlocked: stats.paidCount >= 25,
      progress: ratio(stats.paidCount, 25),
    ),
    AchievementDefinition(
      id: 'donations_50',
      titleId: 'Legenda Berbagi',
      titleEn: '50 Donations',
      descId: 'Capai 50 kali donasi berhasil.',
      descEn: 'Reach 50 paid donations.',
      category: AchievementCategory.donation,
      icon: Icons.emoji_events_rounded,
      xpReward: 1000,
      unlocked: stats.paidCount >= 50,
      progress: ratio(stats.paidCount, 50),
    ),
    // Streak
    AchievementDefinition(
      id: 'streak_1',
      titleId: 'Streak Pertama',
      titleEn: 'First Streak',
      descId: 'Berdonasi 2 hari berturut-turut.',
      descEn: 'Donate 2 days in a row.',
      category: AchievementCategory.streak,
      icon: Icons.local_fire_department_rounded,
      xpReward: 100,
      unlocked: stats.longestStreak >= 2,
      progress: ratio(stats.longestStreak, 2),
    ),
    AchievementDefinition(
      id: 'streak_3',
      titleId: 'Streak 3 Hari',
      titleEn: '3-Day Streak',
      descId: 'Pertahankan donasi 3 hari berturut-turut.',
      descEn: 'Maintain a 3-day donation streak.',
      category: AchievementCategory.streak,
      icon: Icons.whatshot_rounded,
      xpReward: 200,
      unlocked: stats.longestStreak >= 3,
      progress: ratio(stats.longestStreak, 3),
    ),
    AchievementDefinition(
      id: 'streak_7',
      titleId: 'Streak 7 Hari',
      titleEn: '7-Day Streak',
      descId: 'Pertahankan donasi 7 hari berturut-turut.',
      descEn: 'Maintain a 7-day donation streak.',
      category: AchievementCategory.streak,
      icon: Icons.bolt_rounded,
      xpReward: 400,
      unlocked: stats.longestStreak >= 7,
      progress: ratio(stats.longestStreak, 7),
    ),
    AchievementDefinition(
      id: 'monthly_3',
      titleId: 'Konsisten 3 Bulan',
      titleEn: '3-Month Consistency',
      descId: 'Berdonasi rutin selama 3 bulan berturut-turut.',
      descEn: 'Donate for 3 consecutive months.',
      category: AchievementCategory.streak,
      icon: Icons.calendar_month_rounded,
      xpReward: 500,
      unlocked: stats.monthlyStreak >= 3,
      progress: ratio(stats.monthlyStreak, 3),
    ),
    // Social (membutuhkan event terverifikasi / rules Bryan)
    const AchievementDefinition(
      id: 'first_friend',
      titleId: 'Teman Pertama',
      titleEn: 'First Friend',
      descId: 'Terhubung dengan 1 teman di Bantu Kita.',
      descEn: 'Connect with 1 friend on Bantu Kita.',
      category: AchievementCategory.social,
      icon: Icons.people_rounded,
      xpReward: 75,
      unlocked: false,
      progress: 0,
    ),
    const AchievementDefinition(
      id: 'first_community',
      titleId: 'Gabung Komunitas',
      titleEn: 'First Community',
      descId: 'Bergabung ke komunitas relawan pertama.',
      descEn: 'Join your first volunteer community.',
      category: AchievementCategory.social,
      icon: Icons.groups_rounded,
      xpReward: 75,
      unlocked: false,
      progress: 0,
    ),
    // Volunteer (terkunci sampai ada bukti aktivitas terverifikasi)
    const AchievementDefinition(
      id: 'verified_volunteer',
      titleId: 'Relawan Terverifikasi',
      titleEn: 'Verified Volunteer',
      descId: 'Tersedia setelah bukti aktivitas relawan diverifikasi.',
      descEn: 'Unlocked after verified volunteer activity proof.',
      category: AchievementCategory.volunteer,
      icon: Icons.verified_rounded,
      xpReward: 500,
      unlocked: false,
      progress: 0,
    ),
  ];
}

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = context.watch<AuthProvider>().uid;
    final service = ImpactAnalyticsService();

    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('Pencapaian & Level', 'Achievements & Level')),
      ),
      body: uid == null
          ? Center(
              child: Text(
                context.tr('Silakan login terlebih dahulu.', 'Please sign in.'),
              ),
            )
          : StreamBuilder<ImpactAnalytics>(
              stream: service.watchMyAnalytics(),
              builder: (context, snap) {
                if (snap.connectionState == ConnectionState.waiting &&
                    !snap.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final stats = snap.data ?? ImpactAnalytics.empty();
                final badges = evaluateAchievements(stats);
                final unlockedCount = badges.where((b) => b.unlocked).length;

                return ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: AppTheme.headerGradient,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Level ${stats.level}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${stats.derivedXp} XP • $unlockedCount/${badges.length} ${context.tr('lencana terbuka', 'badges unlocked')}',
                            style: const TextStyle(color: Colors.white70),
                          ),
                          const SizedBox(height: 12),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: LinearProgressIndicator(
                              value: stats.levelProgress,
                              minHeight: 8,
                              backgroundColor: Colors.white24,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${stats.xpIntoLevel} / ${stats.xpForNextLevel} XP ${context.tr('menuju Level', 'to Level')} ${stats.level + 1}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            childAspectRatio: 1.05,
                          ),
                      itemCount: badges.length,
                      itemBuilder: (_, i) {
                        final b = badges[i];
                        return Card(
                          color: b.unlocked
                              ? context.colors.softBlue
                              : context.colors.surface,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(14),
                            onTap: () => _showDetail(context, b),
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CircleAvatar(
                                    radius: 24,
                                    backgroundColor: b.unlocked
                                        ? AppTheme.deepBlue
                                        : context.colors.border,
                                    child: Icon(
                                      b.icon,
                                      color: b.unlocked
                                          ? Colors.white
                                          : context.colors.textSecondary,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    context.tr(b.titleId, b.titleEn),
                                    textAlign: TextAlign.center,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  LinearProgressIndicator(
                                    value: b.progress,
                                    minHeight: 5,
                                    backgroundColor: context.colors.border,
                                    color: b.unlocked
                                        ? AppTheme.success
                                        : AppTheme.deepBlue,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                );
              },
            ),
    );
  }

  void _showDetail(BuildContext context, AchievementDefinition b) {
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: b.unlocked
                    ? AppTheme.deepBlue
                    : context.colors.border,
                child: Icon(b.icon, size: 32, color: Colors.white),
              ),
              const SizedBox(height: 12),
              Text(
                context.tr(b.titleId, b.titleEn),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                context.tr(b.descId, b.descEn),
                textAlign: TextAlign.center,
                style: TextStyle(color: context.colors.textSecondary),
              ),
              const SizedBox(height: 8),
              Chip(label: Text('+${b.xpReward} XP')),
              if (b.unlocked) ...[
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(ctx);
                    showShareToChatSheet(
                      context,
                      shareType: 'achievement',
                      targetId: b.id,
                      title:
                          '🏆 ${context.tr(b.titleId, b.titleEn)} — Bantu Kita',
                      subtitle: context.tr(b.descId, b.descEn),
                    );
                  },
                  icon: const Icon(Icons.share_rounded),
                  label: Text(
                    context.tr('Bagikan ke Chat', 'Share to Chat'),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
