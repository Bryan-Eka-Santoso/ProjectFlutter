import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_language.dart';
import '../../models/app_user.dart';
import '../../providers/settings_provider.dart';
import '../../services/app_prefs.dart';
import '../../theme/app_theme.dart';

/// Menggantikan MLOADING1..MLOADING6 (3 slide ID + 3 slide EN) menjadi 1 layar Onboarding.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  Future<void> _goToLogin() async {
    await context.read<AppPrefs>().markOnboardingSeen();
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, '/login');
  }

  bool get _isEnglish => context.isEnglish;

  void _toggleLanguage() {
    final settings = context.read<SettingsProvider>();
    settings.update(
      UserSettings(
        language: _isEnglish ? 'id' : 'en',
        darkMode: settings.darkMode,
        anonDefault: settings.anonDefault,
      ),
    );
  }

  List<({String title, String subtitle, IconData icon})> get _slides {
    if (_isEnglish) {
      return const [
        (
          title: 'Their Smiles,\nOur Hope',
          subtitle:
              'Every small kindness you share brings hope and warmth to children in need.',
          icon: Icons.sentiment_very_satisfied_rounded,
        ),
        (
          title: 'When Disaster Strikes,\nWe Are There',
          subtitle:
              'Respond quickly and transparently to help communities recover from emergencies.',
          icon: Icons.handshake_rounded,
        ),
        (
          title: 'Caring that\nSaves Lives',
          subtitle:
              'Join thousands of donors and volunteers across Indonesia on Bantu Kita.',
          icon: Icons.favorite_rounded,
        ),
      ];
    }
    return const [
      (
        title: 'Senyum Mereka,\nHarapan Kita',
        subtitle:
            'Setiap kebaikan kecil yang kamu bagikan membawa harapan baru bagi mereka yang membutuhkan.',
        icon: Icons.sentiment_very_satisfied_rounded,
      ),
      (
        title: 'Saat Musibah Datang,\nKita Hadir',
        subtitle:
            'Salurkan bantuan tanggap darurat secara cepat, mudah, dan transparan.',
        icon: Icons.handshake_rounded,
      ),
      (
        title: 'Peduli yang\nMenyelamatkan',
        subtitle:
            'Bergabung bersama ribuan donatur dan relawan untuk menebar kebaikan bersama Bantu Kita.',
        icon: Icons.favorite_rounded,
      ),
    ];
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final slides = _slides;
    final isLast = _currentPage == slides.length - 1;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  OutlinedButton.icon(
                    onPressed: _toggleLanguage,
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(0, 36),
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      side: BorderSide(color: context.colors.border),
                      foregroundColor: context.colors.textPrimary,
                    ),
                    icon: const Icon(Icons.language_rounded, size: 18),
                    label: Text(_isEnglish ? 'English' : 'Indonesia'),
                  ),
                  if (!isLast)
                    TextButton(
                      onPressed: _goToLogin,
                      child: Text(_isEnglish ? 'Skip' : 'Lewati'),
                    ),
                ],
              ),
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: slides.length,
                  onPageChanged: (index) =>
                      setState(() => _currentPage = index),
                  itemBuilder: (context, index) {
                    final slide = slides[index];
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 180,
                          height: 180,
                          decoration: BoxDecoration(
                            color: context.colors.softBlue,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            slide.icon,
                            size: 88,
                            color: AppTheme.deepBlue,
                          ),
                        ),
                        const SizedBox(height: 36),
                        Text(
                          slide.title,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                            color: context.colors.textPrimary,
                            height: 1.25,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          slide.subtitle,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: context.colors.textSecondary,
                            height: 1.5,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  slides.length,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: _currentPage == index ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: _currentPage == index
                          ? AppTheme.deepBlue
                          : context.colors.border,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              if (isLast) ...[
                ElevatedButton(
                  onPressed: _goToLogin,
                  child: Text(
                    _isEnglish ? 'Sign In or Register' : 'Masuk atau Daftar',
                  ),
                ),
              ] else
                ElevatedButton(
                  onPressed: () {
                    _controller.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                    );
                  },
                  child: Text(_isEnglish ? 'Next' : 'Lanjut'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
