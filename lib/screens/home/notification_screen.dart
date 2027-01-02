import 'package:flutter/material.dart';
import '../../l10n/app_language.dart';
import '../../theme/app_theme.dart';

/// Menggantikan NOTIFIKASIPEMBERITAHUAN & NOTIFIKASIKABAR dalam 1 layar dengan TabBar.
class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(context.tr('Notifikasi', 'Notifications')),
          bottom: TabBar(
            labelColor: AppTheme.deepBlue,
            indicatorColor: AppTheme.deepBlue,
            tabs: [
              Tab(text: context.tr('Pemberitahuan', 'Updates')),
              Tab(text: context.tr('Pengumuman', 'Announcements')),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _NotificationList(
              items: [
                (
                  title: 'Donasimu Berhasil',
                  body:
                      'Terima kasih! Donasi Rp1.500.000 untuk Cahaya Pendidikan telah diterima.',
                  time: 'Baru saja',
                  icon: Icons.check_circle_rounded,
                  color: AppTheme.success,
                ),
                (
                  title: 'Kebutuhan Mendesak di Panti Terdekat',
                  body:
                      'Panti Asuhan Sejahtera membutuhkan 10L Minyak Goreng untuk bulan ini.',
                  time: '2 jam lalu',
                  icon: Icons.campaign_rounded,
                  color: AppTheme.warning,
                ),
                (
                  title: 'Bantuanmu Telah Tersalurkan',
                  body:
                      'Dana renovasi ruang kelas telah dicairkan. Lihat laporan kegiatannya sekarang.',
                  time: 'Kemarin',
                  icon: Icons.volunteer_activism_rounded,
                  color: AppTheme.deepBlue,
                ),
              ],
            ),
            _NotificationList(
              items: [
                (
                  title: 'Pemeliharaan Sistem Terjadwal',
                  body:
                      'Aplikasi Bantu Kita akan menjalani pemeliharaan ringan pada Minggu pukul 01.00 - 02.00 WIB.',
                  time: '3 hari lalu',
                  icon: Icons.info_rounded,
                  color: AppTheme.deepBlue,
                ),
                (
                  title: 'Fitur Transparansi Dana Terbaru',
                  body:
                      'Kini kamu dapat memantau riwayat pencairan dana dan laporan kegiatan secara real-time.',
                  time: '1 minggu lalu',
                  icon: Icons.verified_user_rounded,
                  color: AppTheme.success,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _NotificationList extends StatelessWidget {
  final List<
      ({
        String title,
        String body,
        String time,
        IconData icon,
        Color color,
      })> items;

  const _NotificationList({required this.items});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final item = items[index];
        return Card(
          child: ListTile(
            contentPadding: const EdgeInsets.all(14),
            leading: CircleAvatar(
              backgroundColor: item.color.withValues(alpha: 0.14),
              child: Icon(item.icon, color: item.color),
            ),
            title: Text(
              item.title,
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.body, style: const TextStyle(fontSize: 13)),
                  const SizedBox(height: 6),
                  Text(
                    item.time,
                    style: TextStyle(
                      fontSize: 11,
                      color: context.colors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
