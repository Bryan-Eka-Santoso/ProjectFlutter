import 'package:flutter/material.dart';

/// Menggantikan PENGATURAN, CHANGEEN, dan CHANGEINDO.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _language = 'Indonesia';
  bool _darkMode = false;
  bool _defaultAnonymous = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.language_rounded),
                  title: const Text('Bahasa Aplikasi'),
                  subtitle: Text(_language),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () async {
                    final selected = await showModalBottomSheet<String>(
                      context: context,
                      builder: (ctx) => SafeArea(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ListTile(
                              title: const Text('Indonesia'),
                              trailing: _language == 'Indonesia'
                                  ? const Icon(Icons.check_rounded)
                                  : null,
                              onTap: () => Navigator.pop(ctx, 'Indonesia'),
                            ),
                            ListTile(
                              title: const Text('English'),
                              trailing: _language == 'English'
                                  ? const Icon(Icons.check_rounded)
                                  : null,
                              onTap: () => Navigator.pop(ctx, 'English'),
                            ),
                          ],
                        ),
                      ),
                    );
                    if (selected != null) {
                      setState(() => _language = selected);
                    }
                  },
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const Icon(Icons.dark_mode_outlined),
                  title: const Text('Mode Gelap'),
                  subtitle: Text(_darkMode ? 'Gelap' : 'Terang'),
                  value: _darkMode,
                  onChanged: (v) => setState(() => _darkMode = v),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const Icon(Icons.visibility_off_outlined),
                  title: const Text('Donasi sebagai Anonim'),
                  subtitle: const Text('Sembunyikan nama secara default'),
                  value: _defaultAnonymous,
                  onChanged: (v) => setState(() => _defaultAnonymous = v),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
