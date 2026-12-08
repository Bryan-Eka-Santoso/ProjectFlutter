import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/app_user.dart';
import '../../providers/auth_provider.dart';

/// Menggantikan PENGATURAN, CHANGEEN, dan CHANGEINDO.
///
/// Pengaturan disimpan di `users/{uid}.settings`, jadi ikut terbawa
/// saat user login di HP lain.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  static const _languages = {'id': 'Indonesia', 'en': 'English'};

  Future<void> _save(BuildContext context, UserSettings settings) async {
    try {
      await context.read<AuthProvider>().updateSettings(settings);
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Gagal menyimpan: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user;
    final settings = user?.settings ?? const UserSettings();
    final enabled = user != null;

    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Column(
              children: [
                ListTile(
                  enabled: enabled,
                  leading: const Icon(Icons.language_rounded),
                  title: const Text('Bahasa Aplikasi'),
                  subtitle: Text(_languages[settings.language] ?? 'Indonesia'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () async {
                    final selected = await showModalBottomSheet<String>(
                      context: context,
                      builder: (ctx) => SafeArea(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            for (final entry in _languages.entries)
                              ListTile(
                                title: Text(entry.value),
                                trailing: settings.language == entry.key
                                    ? const Icon(Icons.check_rounded)
                                    : null,
                                onTap: () => Navigator.pop(ctx, entry.key),
                              ),
                          ],
                        ),
                      ),
                    );
                    if (selected != null && context.mounted) {
                      await _save(
                        context,
                        settings.copyWith(language: selected),
                      );
                    }
                  },
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const Icon(Icons.dark_mode_outlined),
                  title: const Text('Mode Gelap'),
                  subtitle: Text(settings.darkMode ? 'Gelap' : 'Terang'),
                  value: settings.darkMode,
                  onChanged: enabled
                      ? (v) => _save(context, settings.copyWith(darkMode: v))
                      : null,
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const Icon(Icons.visibility_off_outlined),
                  title: const Text('Donasi sebagai Anonim'),
                  subtitle: const Text('Sembunyikan nama secara default'),
                  value: settings.anonDefault,
                  onChanged: enabled
                      ? (v) => _save(context, settings.copyWith(anonDefault: v))
                      : null,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
