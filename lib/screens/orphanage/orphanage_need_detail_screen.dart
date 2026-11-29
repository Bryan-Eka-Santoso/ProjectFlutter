import 'package:flutter/material.dart';
import '../../data/dummy_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';

/// Menggantikan KEBUTUHANPANTI.
class OrphanageNeedDetailScreen extends StatelessWidget {
  final OrphanageNeed need;

  const OrphanageNeedDetailScreen({super.key, required this.need});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kebutuhan Panti')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            height: 180,
            decoration: BoxDecoration(
              color: AppTheme.softBlue,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.inventory_2_rounded,
              size: 72,
              color: AppTheme.deepBlue,
            ),
          ),
          const SizedBox(height: 16),
          VerifiedBadge(label: '${need.orphanageName} Terverifikasi'),
          const SizedBox(height: 6),
          Text(
            '${need.title}\n${need.period}',
            style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              const Icon(
                Icons.location_on_outlined,
                size: 16,
                color: AppTheme.textSecondary,
              ),
              const SizedBox(width: 4),
              Text(
                need.location,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppTheme.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: need.progress,
              minHeight: 8,
              backgroundColor: AppTheme.softBlue,
              color: AppTheme.success,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Terkumpul ${need.collectedQty}${need.unit} dari ${need.targetQty}${need.unit}',
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              Text(
                '${need.daysLeft} Hari Lagi',
                style: const TextStyle(color: AppTheme.textSecondary),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(
                Icons.sell_outlined,
                color: AppTheme.deepBlue,
              ),
              title: const Text('Estimasi Harga Satuan'),
              trailing: Text(
                '${DummyData.formatRupiah(need.pricePerUnit)}/${need.unit}',
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  color: AppTheme.deepBlue,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(
                context,
                '/donation-checkout',
                arguments: DummyData.campaigns[1],
              );
            },
            child: const Text('Bantu Penuhi Kebutuhan'),
          ),
        ],
      ),
    );
  }
}
