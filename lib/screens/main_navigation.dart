import 'package:flutter/material.dart';
import '../l10n/app_language.dart';
import '../theme/app_theme.dart';
import 'account/account_screen.dart';
import 'donation/donation_screen.dart';
import 'home/home_screen.dart';
import 'impact/impact_screen.dart';
import 'messages/messages_screen.dart';

/// Navigasi utama aplikasi Bantu Kita setelah pengguna login.
class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(onOpenDonationsTab: () => setState(() => _currentIndex = 1)),
      const DonationScreen(),
      const ImpactScreen(),
      const MessagesScreen(),
      const AccountScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) => setState(() => _currentIndex = index),
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded, color: AppTheme.deepBlue),
            label: context.tr('Beranda', 'Home'),
          ),
          NavigationDestination(
            icon: Icon(Icons.volunteer_activism_outlined),
            selectedIcon: Icon(
              Icons.volunteer_activism_rounded,
              color: AppTheme.deepBlue,
            ),
            label: context.tr('Donasi', 'Donate'),
          ),
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            selectedIcon: Icon(
              Icons.insights_rounded,
              color: AppTheme.deepBlue,
            ),
            label: context.tr('Dampak', 'Impact'),
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_bubble_outline_rounded),
            selectedIcon: Icon(
              Icons.chat_bubble_rounded,
              color: AppTheme.deepBlue,
            ),
            label: context.tr('Pesan', 'Messages'),
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded, color: AppTheme.deepBlue),
            label: context.tr('Akun', 'Account'),
          ),
        ],
      ),
    );
  }
}
