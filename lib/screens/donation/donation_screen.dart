import 'package:flutter/material.dart';
import '../../data/dummy_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';

/// Menggantikan DONASI & DONASISELENGKAPNYA.
class DonationScreen extends StatefulWidget {
  const DonationScreen({super.key});

  @override
  State<DonationScreen> createState() => _DonationScreenState();
}

class _DonationScreenState extends State<DonationScreen> {
  String? _selectedCategory;

  List<DonationCampaign> get _filteredCampaigns {
    if (_selectedCategory == null) return DummyData.campaigns;
    return DummyData.campaigns
        .where((c) => c.category == _selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final campaigns = _filteredCampaigns;

    return Scaffold(
      appBar: AppBar(title: const Text('Donasi')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SectionHeader(
            title: 'Kategori Donasi',
            actionText: _selectedCategory != null ? 'Reset Filter' : null,
            onAction: _selectedCategory != null
                ? () => setState(() => _selectedCategory = null)
                : null,
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 12,
              crossAxisSpacing: 8,
              childAspectRatio: 0.85,
            ),
            itemCount: DummyData.categories.length,
            itemBuilder: (context, index) {
              final cat = DummyData.categories[index];
              final selected = _selectedCategory == cat.name;
              return InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () {
                  setState(() {
                    _selectedCategory = selected ? null : cat.name;
                  });
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: selected
                            ? AppTheme.deepBlue
                            : cat.color.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        cat.icon,
                        color: selected ? Colors.white : cat.color,
                        size: 24,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      cat.name,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: selected
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: selected
                            ? AppTheme.deepBlue
                            : AppTheme.textPrimary,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          SectionHeader(
            title: _selectedCategory == null
                ? 'Semua Kampanye Donasi'
                : 'Kategori: $_selectedCategory',
          ),
          const SizedBox(height: 10),
          if (campaigns.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Center(
                  child: Text(
                    'Belum ada kampanye di kategori ini.',
                    style: TextStyle(color: AppTheme.textSecondary),
                  ),
                ),
              ),
            )
          else
            ...campaigns.map(
              (campaign) => CampaignCard(
                campaign: campaign,
                onTap: () => Navigator.pushNamed(
                  context,
                  '/donation-detail',
                  arguments: campaign,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
