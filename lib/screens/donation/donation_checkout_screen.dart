import 'package:flutter/material.dart';
import '../../data/dummy_data.dart';
import '../../theme/app_theme.dart';

/// Menggantikan DOASELENGKAPNYA2 & DOASELENGKAPNYALOAD (Form Pembayaran Donasi).
class DonationCheckoutScreen extends StatefulWidget {
  final DonationCampaign campaign;

  const DonationCheckoutScreen({super.key, required this.campaign});

  @override
  State<DonationCheckoutScreen> createState() => _DonationCheckoutScreenState();
}

class _DonationCheckoutScreenState extends State<DonationCheckoutScreen> {
  final List<int> _presets = [25000, 50000, 100000, 500000, 1500000];
  int _selectedAmount = 100000;
  bool _isAnonymous = false;
  String _paymentMethod = 'QRIS';
  final TextEditingController _prayerController = TextEditingController();

  @override
  void dispose() {
    _prayerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pembayaran Donasi')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: widget.campaign.coverColor.withValues(
                  alpha: 0.14,
                ),
                child: Icon(
                  widget.campaign.coverIcon,
                  color: widget.campaign.coverColor,
                ),
              ),
              title: Text(
                widget.campaign.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Text(widget.campaign.organizer),
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Pilih Nominal Donasi',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _presets.map((amount) {
              final selected = _selectedAmount == amount;
              return ChoiceChip(
                label: Text(DummyData.formatRupiah(amount)),
                selected: selected,
                selectedColor: AppTheme.deepBlue,
                labelStyle: TextStyle(
                  color: selected ? Colors.white : AppTheme.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
                onSelected: (_) => setState(() => _selectedAmount = amount),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text(
              'Sembunyikan nama saya (Donasi Anonim)',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
            value: _isAnonymous,
            onChanged: (v) => setState(() => _isAnonymous = v),
          ),
          const SizedBox(height: 10),
          const Text(
            'Sertakan doa dan dukungan (opsional)',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _prayerController,
            maxLines: 3,
            decoration: const InputDecoration(
              hintText: 'Tulis doa atau dukungan terbaikmu di sini...',
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Metode Pembayaran',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(
                    Icons.qr_code_2_rounded,
                    color: AppTheme.deepBlue,
                  ),
                  title: const Text('QRIS (Semua E-Wallet & Mobile Banking)'),
                  trailing: Icon(
                    _paymentMethod == 'QRIS'
                        ? Icons.radio_button_checked
                        : Icons.radio_button_off,
                    color: AppTheme.deepBlue,
                  ),
                  onTap: () => setState(() => _paymentMethod = 'QRIS'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(
                    Icons.account_balance_wallet_outlined,
                    color: AppTheme.deepBlue,
                  ),
                  title: const Text('Dompet Donasimu'),
                  trailing: Icon(
                    _paymentMethod == 'Dompet'
                        ? Icons.radio_button_checked
                        : Icons.radio_button_off,
                    color: AppTheme.deepBlue,
                  ),
                  onTap: () => setState(() => _paymentMethod = 'Dompet'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(
                context,
                '/qris-payment',
                arguments: (campaign: widget.campaign, amount: _selectedAmount),
              );
            },
            child: Text(
              'Lanjut Pembayaran (${DummyData.formatRupiah(_selectedAmount)})',
            ),
          ),
        ],
      ),
    );
  }
}
