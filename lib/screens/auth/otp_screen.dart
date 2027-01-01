import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_language.dart';
import '../../providers/auth_provider.dart';
import '../../services/auth_service.dart';
import '../../theme/app_theme.dart';

/// Menggantikan MASUK3–MASUK5 dan DAFTAR4–DAFTAR6.
///
/// Verifikasi akun lewat link yang dikirim Firebase ke email user
/// (Firebase tidak menyediakan kode OTP lewat email).
class OtpVerificationScreen extends StatefulWidget {
  final String destination;

  const OtpVerificationScreen({super.key, required this.destination});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  static const _resendCooldown = 59;

  int _secondsLeft = _resendCooldown;
  bool _isChecking = false;
  Timer? _countdownTimer;
  Timer? _pollTimer;

  @override
  void initState() {
    super.initState();
    _startCountdown();
    // Cek otomatis tiap 5 detik supaya user tidak perlu menekan tombol.
    _pollTimer = Timer.periodic(
      const Duration(seconds: 5),
      (_) => _checkVerified(silent: true),
    );
  }

  void _startCountdown() {
    _countdownTimer?.cancel();
    setState(() => _secondsLeft = _resendCooldown);
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      if (_secondsLeft <= 1) {
        timer.cancel();
        setState(() => _secondsLeft = 0);
      } else {
        setState(() => _secondsLeft--);
      }
    });
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _checkVerified({bool silent = false}) async {
    if (_isChecking) return;
    if (!silent) setState(() => _isChecking = true);
    try {
      final verified = await context.read<AuthProvider>().checkEmailVerified();
      if (!mounted) return;
      if (verified) {
        _pollTimer?.cancel();
        Navigator.pushNamedAndRemoveUntil(context, '/main', (route) => false);
      } else if (!silent) {
        _showMessage(
          context.tr(
            'Email belum terverifikasi. Klik link di email kamu terlebih dahulu.',
            'Email not verified yet. Click the link in your email first.',
          ),
        );
      }
    } catch (e) {
      if (!silent && mounted)
        _showMessage(
          context.tr(
            'Gagal memeriksa status: $e',
            'Failed to check status: $e',
          ),
        );
    } finally {
      if (!silent && mounted) setState(() => _isChecking = false);
    }
  }

  Future<void> _resend() async {
    try {
      await context.read<AuthProvider>().resendVerificationEmail();
      if (!mounted) return;
      _showMessage(
        context.tr(
          'Link verifikasi dikirim ulang ke ${widget.destination}.',
          'Verification link resent to ${widget.destination}.',
        ),
      );
      _startCountdown();
    } on AuthFailure catch (e) {
      _showMessage(e.message);
    }
  }

  Future<void> _useAnotherAccount() async {
    _pollTimer?.cancel();
    await context.read<AuthProvider>().signOut();
    if (!mounted) return;
    Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    _pollTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('Verifikasi Email', 'Email Verification')),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 40,
                backgroundColor: context.colors.softBlue,
                child: Icon(
                  Icons.mark_email_unread_outlined,
                  size: 40,
                  color: AppTheme.deepBlue,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              context.tr('Cek Email Kamu', 'Check Your Email'),
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: context.colors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              context.tr(
                'Link verifikasi telah dikirim ke ${widget.destination}. '
                    'Buka email tersebut (cek juga folder Spam), klik link-nya, '
                    'lalu kembali ke aplikasi ini.',
                'A verification link was sent to ${widget.destination}. '
                    'Open the email (check the Spam folder too), click the link, '
                    'then come back to this app.',
              ),
              style: TextStyle(
                fontSize: 14,
                color: context.colors.textSecondary,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 24),
            Center(
              child: _secondsLeft > 0
                  ? Text(
                      context.tr(
                        'Kirim ulang link dalam $_secondsLeft detik',
                        'Resend link in $_secondsLeft seconds',
                      ),
                      style: TextStyle(color: context.colors.textSecondary),
                    )
                  : TextButton(
                      onPressed: _resend,
                      child: Text(
                        context.tr(
                          'Kirim Ulang Link Verifikasi',
                          'Resend Verification Link',
                        ),
                      ),
                    ),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: _isChecking ? null : () => _checkVerified(),
              child: _isChecking
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2.5,
                      ),
                    )
                  : Text(context.tr('Saya Sudah Verifikasi', "I've Verified")),
            ),
            const SizedBox(height: 8),
            Center(
              child: TextButton(
                onPressed: _useAnotherAccount,
                child: Text(
                  context.tr('Gunakan akun lain', 'Use another account'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
