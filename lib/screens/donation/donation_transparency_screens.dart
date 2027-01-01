import 'package:flutter/material.dart';
import '../../l10n/app_language.dart';
import '../../data/dummy_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';

/// Menggantikan INFORMASIPENGGUNAANDANA.
class FundUsageScreen extends StatelessWidget {
  final DonationCampaign campaign;

  const FundUsageScreen({super.key, required this.campaign});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.tr('Informasi Penggunaan Dana', 'Fund Usage Info'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  VerifiedBadge(label: context.tr('${campaign.organizer} Terverifikasi', '${campaign.organizer} Verified')),
                  const SizedBox(height: 8),
                  Text(
                    campaign.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Divider(height: 24),
                  _InfoRow(
                    label: context.tr('Jumlah donasi', 'Number of donations'),
                    value: context.tr('${campaign.donorCount} transaksi', '${campaign.donorCount} transactions'),
                  ),
                  const SizedBox(height: 8),
                  _InfoRow(
                    label: context.tr('Jumlah donatur', 'Number of donors'),
                    value: '11.198 orang',
                  ),
                  const SizedBox(height: 8),
                  _InfoRow(
                    label: context.tr('Dana terkumpul', 'Funds collected'),
                    value: DummyData.formatRupiah(campaign.collected),
                    highlight: true,
                  ),
                  const SizedBox(height: 8),
                  _InfoRow(
                    label: context.tr('Dana sudah dicairkan', 'Funds disbursed'),
                    value: 'Rp114.161.500',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () => Navigator.pushNamed(
              context,
              '/fund-disbursement',
              arguments: campaign,
            ),
            icon: const Icon(Icons.account_balance_rounded),
            label: Text(context.tr('Lihat Riwayat Pencairan Dana (1)', 'View Disbursement History (1)')),
          ),
        ],
      ),
    );
  }
}

/// Menggantikan PENCAIRANDANA.
class FundDisbursementScreen extends StatelessWidget {
  final DonationCampaign campaign;

  const FundDisbursementScreen({super.key, required this.campaign});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.tr('Pencairan Dana (1)', 'Disbursements (1)'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '8 Februari 2026',
                        style: TextStyle(
                          fontSize: 12,
                          color: context.colors.textSecondary,
                        ),
                      ),
                      Chip(
                        label: Text(context.tr('Sudah Dicairkan', 'Disbursed')),
                        backgroundColor: AppTheme.success.withValues(alpha: 0.15),
                        labelStyle: TextStyle(
                          color: AppTheme.success,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Pencairan Dana Rp114.161.500',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Dicairkan kepada ${campaign.organizer} untuk pembelian material bangunan, cat, jendela, dan pintu ruang kelas.',
                    style: TextStyle(
                      fontSize: 13,
                      color: context.colors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Menggantikan LAPORANKEGIATAN.
class ActivityReportScreen extends StatelessWidget {
  final DonationCampaign campaign;

  const ActivityReportScreen({super.key, required this.campaign});

  @override
  Widget build(BuildContext context) {
    const reports = [
      (
        date: '8 Februari 2026',
        title: 'Tanda Terima / Surat Penerimaan Dana',
        desc:
            'Dana tahap 1 sebesar Rp114.161.500 telah diterima oleh pihak sekolah dan panitia renovasi.',
      ),
      (
        date: '14 Februari 2026',
        title: 'Proses Pengecatan & Pemasangan Jendela dan Pintu Sekolah',
        desc:
            'Pekerjaan renovasi 3 ruang kelas sedang berlangsung bersama relawan dan warga sekitar.',
      ),
      (
        date: '22 Februari 2026',
        title: 'Serah Terima Ruang Kelas Baru',
        desc:
            'Ruang kelas telah selesai direnovasi dan siap digunakan kembali oleh para siswa.',
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(context.tr('Laporan Kegiatan (3)', 'Activity Reports (3)'))),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: reports.length,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final r = reports[index];
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    r.date,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppTheme.deepBlue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    r.title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    r.desc,
                    style: TextStyle(
                      fontSize: 13,
                      color: context.colors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Menggantikan RIWAYATDONATUR.
class DonorHistoryScreen extends StatelessWidget {
  final DonationCampaign campaign;

  const DonorHistoryScreen({super.key, required this.campaign});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.tr('Riwayat Donatur (${campaign.donorCount})', 'Donor History (${campaign.donorCount})'))),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: DummyData.donors.length,
        separatorBuilder: (_, _) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final donor = DummyData.donors[index];
          return Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: context.colors.softBlue,
                child: Icon(Icons.person_rounded, color: AppTheme.deepBlue),
              ),
              title: Text(
                donor.name,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Text(
                context.tr('Berdonasi sebesar ${DummyData.formatRupiah(donor.amount)}', 'Donated ${DummyData.formatRupiah(donor.amount)}'),
              ),
              trailing: Text(
                donor.date,
                style: TextStyle(
                  fontSize: 11,
                  color: context.colors.textSecondary,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Menggantikan DOASELENGKAPNYA.
class PrayersScreen extends StatelessWidget {
  final DonationCampaign campaign;

  const PrayersScreen({super.key, required this.campaign});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.tr('Semua Doa-doa (4)', 'All Prayers (4)'))),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: DummyData.donors.length,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final donor = DummyData.donors[index];
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        donor.name,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      Text(
                        donor.date,
                        style: TextStyle(
                          fontSize: 11,
                          color: context.colors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    donor.prayer,
                    style: TextStyle(
                      fontSize: 13,
                      color: context.colors.textPrimary,
                      height: 1.45,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final bool highlight;

  const _InfoRow({
    required this.label,
    required this.value,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 13, color: context.colors.textSecondary),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: highlight ? AppTheme.deepBlue : context.colors.textPrimary,
          ),
        ),
      ],
    );
  }
}
