import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_language.dart';
import '../../providers/auth_provider.dart';
import '../../services/app_prefs.dart';
import '../../theme/app_theme.dart';

/// Menggantikan SPLASHSCREEN1, SPLASHSCREEN2, SPLASHSCREEN3.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _decideNextRoute();
  }

  /// Tunggu minimal 2 detik dan status login, lalu arahkan ke layar yang tepat.
  Future<void> _decideNextRoute() async {
    final auth = context.read<AuthProvider>();
    final prefs = context.read<AppPrefs>();
    await Future.wait([
      Future<void>.delayed(const Duration(seconds: 2)),
      auth.ready,
    ]);
    if (!mounted) return;

    final String route;
    switch (auth.status) {
      case AuthStatus.signedIn:
        route = '/main';
      case AuthStatus.unverified:
        route = '/otp';
      case AuthStatus.signedOut:
      case AuthStatus.unknown:
        route = prefs.onboardingSeen ? '/login' : '/onboarding';
    }
    Navigator.pushReplacementNamed(context, route, arguments: auth.email);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(gradient: AppTheme.headerGradient),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.12),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.volunteer_activism_rounded,
                  size: 52,
                  color: AppTheme.deepBlue,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Bantu Kita',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                context.tr(
                  'Satu Kebaikanmu Mengubah Hari Mereka',
                  'Your Kindness Changes Their Day',
                ),
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.9),
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 36),
              const SizedBox(
                width: 28,
                height: 28,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
