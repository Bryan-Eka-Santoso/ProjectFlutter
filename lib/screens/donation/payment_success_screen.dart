import 'package:flutter/material.dart';
import '../../l10n/app_language.dart';
import '../../data/dummy_data.dart';
import '../../theme/app_theme.dart';

/// Menggantikan PEMBAYARANQRIS3.
class PaymentSuccessScreen extends StatelessWidget {
  final DonationCampaign campaign;
  final int amount;

  const PaymentSuccessScreen({
    super.key,
    required this.campaign,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('Status Pembayaran', 'Payment Status')),
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 28),
          child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 44,
              backgroundColor: AppTheme.success.withValues(alpha: 0.15),
              child: Icon(
                Icons.check_circle_rounded,
                size: 56,
                color: AppTheme.success,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              context.tr('Terima Kasih!', 'Thank You!'),
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            Text(
              context.tr('Pembayaran Berhasil.\nDonasi Anda akan segera disalurkan.', 'Payment Successful.\nYour donation will be delivered soon.'),
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: context.colors.textSecondary),
            ),
            const SizedBox(height: 24),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      campaign.organizer,
                      style: TextStyle(
                        fontSize: 12,
                        color: context.colors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      campaign.title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Divider(height: 24),
                    Text(
                      DummyData.formatRupiah(amount),
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.deepBlue,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/main',
                  (route) => false,
                );
              },
              child: Text(context.tr('Kembali ke Beranda', 'Back to Home')),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              child: Text(context.tr('Donasi Lagi', 'Donate Again')),
            ),
          ],
        ),
      ),
    ),
    );
  }
}
