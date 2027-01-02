import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_language.dart';
import '../../data/dummy_data.dart';
import '../../providers/settings_provider.dart';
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
  // Awalnya mengikuti pengaturan "Donasi sebagai Anonim".
  late bool _isAnonymous = context.read<SettingsProvider>().anonDefault;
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
      appBar: AppBar(title: Text(context.tr('Pembayaran Donasi', 'Donation Payment'))),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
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
          Text(
            context.tr('Pilih Nominal Donasi', 'Choose Donation Amount'),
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
                  color: selected ? Colors.white : context.colors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
                onSelected: (_) => setState(() => _selectedAmount = amount),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(
              context.tr('Sembunyikan nama saya (Donasi Anonim)', 'Hide my name (Anonymous Donation)'),
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
            value: _isAnonymous,
            onChanged: (v) => setState(() => _isAnonymous = v),
          ),
          const SizedBox(height: 10),
          Text(
            context.tr('Sertakan doa dan dukungan (opsional)', 'Add prayers and support (optional)'),
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _prayerController,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: context.tr('Tulis doa atau dukungan terbaikmu di sini...', 'Write your prayers or support here...'),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            context.tr('Metode Pembayaran', 'Payment Method'),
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
                  title: Text(context.tr('QRIS (Semua E-Wallet & Mobile Banking)', 'QRIS (All E-Wallets & Mobile Banking)')),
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
                  title: Text(context.tr('Dompet Donasimu', 'Your Donation Wallet')),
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
              context.tr('Lanjut Pembayaran (${DummyData.formatRupiah(_selectedAmount)})', 'Continue to Payment (${DummyData.formatRupiah(_selectedAmount)})'),
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    ),
    );
  }
}
