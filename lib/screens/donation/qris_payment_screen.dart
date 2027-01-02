import 'package:flutter/material.dart';
import '../../l10n/app_language.dart';
import '../../data/dummy_data.dart';
import '../../theme/app_theme.dart';

/// Menggantikan PEMBAYARANQRIS1 & PEMBAYARANQRIS2.
class QrisPaymentScreen extends StatefulWidget {
  final DonationCampaign campaign;
  final int amount;

  const QrisPaymentScreen({
    super.key,
    required this.campaign,
    required this.amount,
  });

  @override
  State<QrisPaymentScreen> createState() => _QrisPaymentScreenState();
}

class _QrisPaymentScreenState extends State<QrisPaymentScreen> {
  bool _checking = false;

  Future<void> _confirmPayment() async {
    setState(() => _checking = true);
    await Future.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    Navigator.pushReplacementNamed(
      context,
      '/payment-success',
      arguments: (campaign: widget.campaign, amount: widget.amount),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.tr('Pembayaran QRIS', 'QRIS Payment'))),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
          children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Text(
                    context.tr('QR Code Standar Pembayaran Nasional', 'National Standard Payment QR Code'),
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    context.tr('Scan QR Code menggunakan aplikasi e-wallet / m-banking', 'Scan the QR code with your e-wallet / m-banking app'),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      color: context.colors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    width: 210,
                    height: 210,
                    decoration: BoxDecoration(
                      color: context.colors.softBlue,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: context.colors.border),
                    ),
                    child: Icon(
                      Icons.qr_code_2_rounded,
                      size: 164,
                      color: context.colors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    context.tr('Total Pembayaran', 'Total Payment'),
                    style: TextStyle(
                      fontSize: 12,
                      color: context.colors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    DummyData.formatRupiah(widget.amount),
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.deepBlue,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Chip(
                    avatar: Icon(
                      Icons.timer_outlined,
                      size: 16,
                      color: AppTheme.warning,
                    ),
                    label: Text(context.tr('Batas Pembayaran: 00:05:00', 'Payment Deadline: 00:05:00')),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _checking ? null : _confirmPayment,
            child: _checking
                ? const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2.5,
                    ),
                  )
                : Text(context.tr('Cek Status Pembayaran', 'Check Payment Status')),
          ),
          const SizedBox(height: 12),
        ],
      ),
    ),
    );
  }
}
