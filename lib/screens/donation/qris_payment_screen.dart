import 'package:flutter/material.dart';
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
      appBar: AppBar(title: const Text('Pembayaran QRIS')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const Text(
                    'QR Code Standar Pembayaran Nasional',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Scan QR Code menggunakan aplikasi e-wallet / m-banking',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    width: 210,
                    height: 210,
                    decoration: BoxDecoration(
                      color: AppTheme.softBlue,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppTheme.border),
                    ),
                    child: const Icon(
                      Icons.qr_code_2_rounded,
                      size: 164,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Total Pembayaran',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppTheme.textSecondary,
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
                  const Chip(
                    avatar: Icon(
                      Icons.timer_outlined,
                      size: 16,
                      color: AppTheme.warning,
                    ),
                    label: Text('Batas Pembayaran: 00:05:00'),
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
                : const Text('Cek Status Pembayaran'),
          ),
        ],
      ),
    );
  }
}
