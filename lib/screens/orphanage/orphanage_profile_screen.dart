import 'package:flutter/material.dart';
import '../../l10n/app_language.dart';
import '../../data/dummy_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';

/// Menggantikan PROFILPANTIPOSTINGAN, PROFILPANTIPOSTINGAN2, dan PROFILPANTIKEBUTUHAN.
class OrphanageProfileScreen extends StatelessWidget {
  const OrphanageProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(context.tr('Info Panti Asuhan', 'Orphanage Info')),
          actions: [
            IconButton(
              tooltip: context.tr('Tambah Postingan / Kebutuhan', 'Add Post / Need'),
              onPressed: () => Navigator.pushNamed(context, '/create-post'),
              icon: const Icon(Icons.add_box_outlined),
            ),
          ],
        ),
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 36,
                      backgroundColor: context.colors.softBlue,
                      child: Icon(
                        Icons.home_work_rounded,
                        size: 36,
                        color: AppTheme.deepBlue,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const VerifiedBadge(label: DummyData.orphanageName),
                    const SizedBox(height: 4),
                    Text(
                      'Surabaya, Jawa Timur',
                      style: TextStyle(
                        fontSize: 12,
                        color: context.colors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _ProfileStat(value: '40', label: context.tr('Postingan', 'Posts')),
                        _ProfileStat(value: '11.234', label: context.tr('Donatur', 'Donors')),
                        _ProfileStat(value: '203,3 rb', label: context.tr('Pengikut', 'Followers')),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () => Navigator.pushNamed(
                              context,
                              '/chat-detail',
                              arguments: DummyData.directChats.first,
                            ),
                            icon: const Icon(Icons.chat_bubble_outline_rounded),
                            label: Text(context.tr('Hubungi Panti', 'Contact Orphanage')),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () =>
                                Navigator.pushNamed(context, '/nearby'),
                            icon: const Icon(Icons.location_on_outlined),
                            label: Text(context.tr('Lihat Lokasi', 'View Location')),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SliverAppBar(
              pinned: true,
              automaticallyImplyLeading: false,
              toolbarHeight: 0,
              bottom: TabBar(
                labelColor: AppTheme.deepBlue,
                indicatorColor: AppTheme.deepBlue,
                tabs: [
                  Tab(text: context.tr('Postingan', 'Posts')),
                  Tab(text: context.tr('Kebutuhan', 'Needs')),
                ],
              ),
            ),
          ],
          body: TabBarView(
            children: [
              // Tab Postingan
              ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: 3,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (context, index) => Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const VerifiedBadge(label: DummyData.orphanageName),
                        const SizedBox(height: 8),
                        Container(
                          height: 140,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: context.colors.softBlue,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.photo_library_rounded,
                            size: 48,
                            color: AppTheme.deepBlue,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          index == 0
                              ? 'Kegiatan belajar bersama dan makan siang bergizi untuk anak-anak panti.'
                              : index == 1
                                  ? 'Terima kasih kepada para donatur atas bantuan sembako bulan ini.'
                                  : 'Kunjungan dari Relawan Surabaya Peduli di akhir pekan.',
                          style: const TextStyle(fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // Tab Kebutuhan
              ListView(
                padding: const EdgeInsets.all(16),
                children: DummyData.orphanageNeeds
                    .map(
                      (need) => NeedCard(
                        need: need,
                        onTap: () => Navigator.pushNamed(
                          context,
                          '/orphanage-need',
                          arguments: need,
                        ),
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  final String value;
  final String label;

  const _ProfileStat({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: context.colors.textSecondary),
        ),
      ],
    );
  }
}
