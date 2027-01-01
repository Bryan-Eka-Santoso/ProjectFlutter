import 'package:flutter/material.dart';
import '../../l10n/app_language.dart';
import '../../data/dummy_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';

/// Menggantikan SEKITAR.
class NearbyScreen extends StatelessWidget {
  const NearbyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.tr('Panti Asuhan Sekitar', 'Nearby Orphanages'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Placeholder Peta
          Container(
            height: 180,
            decoration: BoxDecoration(
              color: context.colors.softBlue,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppTheme.primaryBlue),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.map_rounded,
                  size: 54,
                  color: AppTheme.deepBlue,
                ),
                SizedBox(height: 8),
                Text(
                  context.tr('Peta Lokasi Panti Sekitar', 'Nearby Orphanage Map'),
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: AppTheme.deepBlue,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Surabaya, Jawa Timur • 2 panti terverifikasi di dekatmu',
                  style: TextStyle(
                    fontSize: 12,
                    color: context.colors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          SectionHeader(title: context.tr('Kebutuhan Panti Terdekat', 'Nearest Orphanage Needs')),
          const SizedBox(height: 10),
          ...DummyData.orphanageNeeds.map(
            (need) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                NeedCard(
                  need: need,
                  onTap: () => Navigator.pushNamed(
                    context,
                    '/orphanage-need',
                    arguments: need,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () =>
                Navigator.pushNamed(context, '/orphanage-profile'),
            icon: const Icon(Icons.home_work_outlined),
            label: const Text('Lihat Profil Panti Asuhan Sejahtera'),
          ),
        ],
      ),
    );
  }
}
