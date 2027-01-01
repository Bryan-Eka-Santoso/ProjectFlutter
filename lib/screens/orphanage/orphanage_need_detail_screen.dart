import 'package:flutter/material.dart';
import '../../l10n/app_language.dart';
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
      appBar: AppBar(title: Text(context.tr('Kebutuhan Panti', 'Orphanage Need'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            height: 180,
            decoration: BoxDecoration(
              color: context.colors.softBlue,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.inventory_2_rounded,
              size: 72,
              color: AppTheme.deepBlue,
            ),
          ),
          const SizedBox(height: 16),
          VerifiedBadge(label: context.tr('${need.orphanageName} Terverifikasi', '${need.orphanageName} Verified')),
          const SizedBox(height: 6),
          Text(
            '${need.title}\n${need.period}',
            style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Icon(
                Icons.location_on_outlined,
                size: 16,
                color: context.colors.textSecondary,
              ),
              const SizedBox(width: 4),
              Text(
                need.location,
                style: TextStyle(
                  fontSize: 13,
                  color: context.colors.textSecondary,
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
              backgroundColor: context.colors.softBlue,
              color: AppTheme.success,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                context.tr('Terkumpul ${need.collectedQty}${need.unit} dari ${need.targetQty}${need.unit}', 'Collected ${need.collectedQty}${need.unit} of ${need.targetQty}${need.unit}'),
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              Text(
                context.tr('${need.daysLeft} Hari Lagi', '${need.daysLeft} Days Left'),
                style: TextStyle(color: context.colors.textSecondary),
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
              title: Text(context.tr('Estimasi Harga Satuan', 'Estimated Unit Price')),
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
            child: Text(context.tr('Bantu Penuhi Kebutuhan', 'Help Fulfill This Need')),
          ),
        ],
      ),
    );
  }
}
