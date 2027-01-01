import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_language.dart';
import '../../data/dummy_data.dart';
import '../../providers/auth_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';

/// Menggantikan BERANDA & BERANDARELAWAN.
class HomeScreen extends StatefulWidget {
  final VoidCallback onOpenDonationsTab;

  const HomeScreen({super.key, required this.onOpenDonationsTab});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _hideBalance = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 150,
            pinned: true,
            backgroundColor: AppTheme.deepBlue,
            foregroundColor: Colors.white,
            title: const Row(
              children: [
                Icon(Icons.volunteer_activism_rounded, size: 22),
                SizedBox(width: 8),
                Text(
                  'Bantu Kita',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            actions: [
              IconButton(
                tooltip: context.tr('Notifikasi', 'Notifications'),
                onPressed: () => Navigator.pushNamed(context, '/notifications'),
                icon: const Icon(Icons.notifications_outlined),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: AppTheme.headerGradient,
                ),
                padding: const EdgeInsets.fromLTRB(16, 92, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      '${context.tr('Halo', 'Hi')}, ${context.watch<AuthProvider>().user?.firstName ?? ''}!',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      context.tr('Siap menebar kebaikan hari ini?', 'Ready to spread kindness today?'),
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Dompet Donasi Card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: context.colors.softBlue,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.account_balance_wallet_rounded,
                            color: AppTheme.deepBlue,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                context.tr('Dompet Donasi', 'Donation Wallet'),
                                style: TextStyle(
                                  fontSize: 12,
                                  color: context.colors.textSecondary,
                                ),
                              ),
                              Row(
                                children: [
                                  Text(
                                    _hideBalance
                                        ? 'Rp••••••••'
                                        : 'Rp1.500.000',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  GestureDetector(
                                    onTap: () => setState(
                                      () => _hideBalance = !_hideBalance,
                                    ),
                                    child: Icon(
                                      _hideBalance
                                          ? Icons.visibility_off_outlined
                                          : Icons.visibility_outlined,
                                      size: 18,
                                      color: context.colors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: context.colors.softBlue,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            context.tr('7 Donasi Otomatis', '7 Automatic Donations'),
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.deepBlue,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),

                // Banner Bantu Panti Terdekatmu
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: AppTheme.headerGradient,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              context.tr('Bantu Panti Terdekatmu', 'Help Orphanages Near You'),
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              context.tr('Temukan kebutuhan mendesak dari panti asuhan di sekitarmu.', 'Find urgent needs from orphanages around you.'),
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        onPressed: () =>
                            Navigator.pushNamed(context, '/nearby'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: AppTheme.deepBlue,
                          minimumSize: const Size(0, 40),
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                        ),
                        child: Text(context.tr('Cari Sekarang', 'Search Now')),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),

                // Quick Menu
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _QuickAction(
                      icon: Icons.favorite_rounded,
                      label: context.tr('Donasi', 'Donate'),
                      color: const Color(0xFF1570EF),
                      onTap: widget.onOpenDonationsTab,
                    ),
                    _QuickAction(
                      icon: Icons.location_on_rounded,
                      label: context.tr('Sekitar', 'Nearby'),
                      color: const Color(0xFF12B76A),
                      onTap: () => Navigator.pushNamed(context, '/nearby'),
                    ),
                    _QuickAction(
                      icon: Icons.home_work_rounded,
                      label: context.tr('Profil Panti', 'Orphanage'),
                      color: const Color(0xFFF79009),
                      onTap: () =>
                          Navigator.pushNamed(context, '/orphanage-profile'),
                    ),
                    _QuickAction(
                      icon: Icons.add_box_rounded,
                      label: context.tr('Postingan', 'Posts'),
                      color: const Color(0xFF7A5AF8),
                      onTap: () => Navigator.pushNamed(context, '/create-post'),
                    ),
                  ],
                ),
                const SizedBox(height: 22),

                // Kebutuhan Panti Terdekat
                SectionHeader(
                  title: context.tr('Kebutuhan Panti Mendesak', 'Urgent Orphanage Needs'),
                  actionText: context.tr('Lihat Sekitar', 'See Nearby'),
                  onAction: () => Navigator.pushNamed(context, '/nearby'),
                ),
                const SizedBox(height: 10),
                ...DummyData.orphanageNeeds.map(
                  (need) => NeedCard(
                    need: need,
                    onTap: () => Navigator.pushNamed(
                      context,
                      '/orphanage-need',
                      arguments: need,
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Kampanye Donasi Pilihan
                SectionHeader(
                  title: context.tr('Kampanye Donasi Pilihan', 'Featured Campaigns'),
                  actionText: context.tr('Lihat Semua', 'See All'),
                  onAction: widget.onOpenDonationsTab,
                ),
                const SizedBox(height: 10),
                ...DummyData.campaigns.map(
                  (campaign) => CampaignCard(
                    campaign: campaign,
                    onTap: () => Navigator.pushNamed(
                      context,
                      '/donation-detail',
                      arguments: campaign,
                    ),
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QuickAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: SizedBox(
        width: 78,
        child: Column(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: color, size: 26),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: context.colors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
