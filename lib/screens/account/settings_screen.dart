import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_language.dart';
import '../../models/app_user.dart';
import '../../providers/auth_provider.dart';
import '../../providers/settings_provider.dart';

/// Menggantikan PENGATURAN, CHANGEEN, dan CHANGEINDO.
///
/// Perubahan langsung berlaku di app, lalu disimpan ke
/// `users/{uid}.settings` supaya ikut terbawa saat login di HP lain.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  static const _languages = {'id': 'Indonesia', 'en': 'English'};

  Future<void> _save(BuildContext context, UserSettings settings) async {
    final previous = context.read<SettingsProvider>().settings;
    final messenger = ScaffoldMessenger.of(context);
    final failedText = context.tr('Gagal menyimpan', 'Failed to save');
    await context.read<SettingsProvider>().update(settings);
    try {
      if (!context.mounted) return;
      await context.read<AuthProvider>().updateSettings(settings);
    } catch (e) {
      if (context.mounted) {
        await context.read<SettingsProvider>().update(previous);
      }
      messenger.showSnackBar(SnackBar(content: Text('$failedText: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>().settings;
    final enabled = context.watch<AuthProvider>().user != null;

    return Scaffold(
      appBar: AppBar(title: Text(context.tr('Pengaturan', 'Settings'))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        children: [
          Card(
            child: Column(
              children: [
                ListTile(
                  enabled: enabled,
                  leading: const Icon(Icons.language_rounded),
                  title: Text(context.tr('Bahasa Aplikasi', 'App Language')),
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
                  title: Text(context.tr('Mode Gelap', 'Dark Mode')),
                  subtitle: Text(
                    settings.darkMode
                        ? context.tr('Gelap', 'Dark')
                        : context.tr('Terang', 'Light'),
                  ),
                  value: settings.darkMode,
                  onChanged: enabled
                      ? (v) => _save(context, settings.copyWith(darkMode: v))
                      : null,
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const Icon(Icons.visibility_off_outlined),
                  title: Text(
                    context.tr('Donasi sebagai Anonim', 'Donate Anonymously'),
                  ),
                  subtitle: Text(
                    context.tr(
                      'Sembunyikan nama secara default',
                      'Hide my name by default',
                    ),
                  ),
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
