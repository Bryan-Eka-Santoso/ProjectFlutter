import 'package:flutter/material.dart';
import '../../data/dummy_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';

/// Menggantikan DETAILDONASI & INFORMASIDONASI (duplikat di Figma).
class DonationDetailScreen extends StatelessWidget {
  final DonationCampaign campaign;

  const DonationDetailScreen({super.key, required this.campaign});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Informasi Donasi')),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 96),
        children: [
          Container(
            height: 200,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  campaign.coverColor,
                  campaign.coverColor.withValues(alpha: 0.72),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Center(
              child: Icon(
                campaign.coverIcon,
                size: 76,
                color: Colors.white.withValues(alpha: 0.92),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                VerifiedBadge(label: '${campaign.organizer} Terverifikasi'),
                const SizedBox(height: 8),
                Text(
                  campaign.title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 14),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: campaign.progress,
                    minHeight: 8,
                    backgroundColor: AppTheme.softBlue,
                    color: AppTheme.deepBlue,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Terkumpul',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                        Text(
                          DummyData.formatRupiah(campaign.collected),
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.deepBlue,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      '${campaign.donorCount} Donatur • ${campaign.daysLeft} hari lagi',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                const Text(
                  'Cerita Penggalangan Dana',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                Text(
                  campaign.description,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppTheme.textSecondary,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 20),

                // Menu Transparansi
                const Text(
                  'Transparansi & Kabar Terbaru',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 10),
                Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(
                          Icons.pie_chart_outline_rounded,
                          color: AppTheme.deepBlue,
                        ),
                        title: const Text('Informasi Penggunaan Dana'),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () => Navigator.pushNamed(
                          context,
                          '/fund-usage',
                          arguments: campaign,
                        ),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(
                          Icons.article_outlined,
                          color: AppTheme.deepBlue,
                        ),
                        title: const Text('Laporan Kegiatan (3)'),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () => Navigator.pushNamed(
                          context,
                          '/activity-report',
                          arguments: campaign,
                        ),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(
                          Icons.people_outline_rounded,
                          color: AppTheme.deepBlue,
                        ),
                        title: Text('Riwayat Donatur (${campaign.donorCount})'),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () => Navigator.pushNamed(
                          context,
                          '/donor-history',
                          arguments: campaign,
                        ),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(
                          Icons.favorite_border_rounded,
                          color: AppTheme.deepBlue,
                        ),
                        title: const Text('Semua Doa-doa (4)'),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () => Navigator.pushNamed(
                          context,
                          '/prayers',
                          arguments: campaign,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomSheet: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: AppTheme.border)),
          ),
          child: ElevatedButton(
            onPressed: () => Navigator.pushNamed(
              context,
              '/donation-checkout',
              arguments: campaign,
            ),
            child: const Text('Donasi Sekarang'),
          ),
        ),
      ),
    );
  }
}
