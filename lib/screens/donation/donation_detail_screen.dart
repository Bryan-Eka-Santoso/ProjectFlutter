import 'package:flutter/material.dart';
import '../../l10n/app_language.dart';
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
      appBar: AppBar(title: Text(context.tr('Informasi Donasi', 'Donation Info'))),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 28),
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
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                VerifiedBadge(label: context.tr('${campaign.organizer} Terverifikasi', '${campaign.organizer} Verified')),
                const SizedBox(height: 8),
                Text(
                  campaign.title,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: context.colors.textPrimary,
                  ),
                ),
                const SizedBox(height: 14),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: campaign.progress,
                    minHeight: 8,
                    backgroundColor: context.colors.softBlue,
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
                        Text(
                          context.tr('Terkumpul', 'Collected'),
                          style: TextStyle(
                            fontSize: 12,
                            color: context.colors.textSecondary,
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
                      context.tr('${campaign.donorCount} Donatur • ${campaign.daysLeft} hari lagi', '${campaign.donorCount} Donors • ${campaign.daysLeft} days left'),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: context.colors.textSecondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Text(
                  context.tr('Cerita Penggalangan Dana', 'Fundraising Story'),
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                Text(
                  campaign.description,
                  style: TextStyle(
                    fontSize: 14,
                    color: context.colors.textSecondary,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 20),

                // Menu Transparansi
                Text(
                  context.tr('Transparansi & Kabar Terbaru', 'Transparency & Latest Updates'),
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
                        title: Text(context.tr('Informasi Penggunaan Dana', 'Fund Usage Info')),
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
                        title: Text(context.tr('Laporan Kegiatan (3)', 'Activity Reports (3)')),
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
                        title: Text(context.tr('Riwayat Donatur (${campaign.donorCount})', 'Donor History (${campaign.donorCount})')),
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
                        title: Text(context.tr('Semua Doa-doa (4)', 'All Prayers (4)')),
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
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 18),
          decoration: BoxDecoration(
            color: context.colors.surface,
            border: Border(top: BorderSide(color: context.colors.border)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: ElevatedButton(
            onPressed: () => Navigator.pushNamed(
              context,
              '/donation-checkout',
              arguments: campaign,
            ),
            child: Text(context.tr('Donasi Sekarang', 'Donate Now')),
          ),
        ),
      ),
    );
  }
}
