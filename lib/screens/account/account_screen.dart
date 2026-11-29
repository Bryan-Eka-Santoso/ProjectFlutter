import 'package:flutter/material.dart';
import '../../data/dummy_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';

/// Menggantikan AKUN & AKUNPANTIASUHAN (bisa switch mode Donatur / Panti Asuhan).
class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  bool _isOrphanageMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Akun')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: AppTheme.softBlue,
                    child: Icon(
                      _isOrphanageMode
                          ? Icons.home_work_rounded
                          : Icons.person_rounded,
                      size: 30,
                      color: AppTheme.deepBlue,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (_isOrphanageMode)
                          const VerifiedBadge(label: DummyData.orphanageName)
                        else
                          const Text(
                            DummyData.userName,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        const SizedBox(height: 2),
                        Text(
                          _isOrphanageMode
                              ? 'Mode Akun Panti Asuhan'
                              : DummyData.userEmail,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        _isOrphanageMode
                            ? '/orphanage-profile'
                            : '/edit-account',
                      );
                    },
                    child: Text(_isOrphanageMode ? 'Lihat Profil' : 'Edit'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: SwitchListTile(
              title: const Text(
                'Beralih ke Mode Panti Asuhan',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
              subtitle: const Text(
                'Kelola profil, postingan, dan kebutuhan panti',
                style: TextStyle(fontSize: 12),
              ),
              value: _isOrphanageMode,
              onChanged: (v) => setState(() => _isOrphanageMode = v),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.edit_outlined),
                  title: const Text('Edit Informasi Akun'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => Navigator.pushNamed(context, '/edit-account'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.home_work_outlined),
                  title: const Text('Profil Panti Asuhan'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () =>
                      Navigator.pushNamed(context, '/orphanage-profile'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.settings_outlined),
                  title: const Text('Pengaturan'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => Navigator.pushNamed(context, '/settings'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.verified_user_outlined),
                  title: const Text('Akuntabilitas & Transparansi'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => Navigator.pushNamed(
                    context,
                    '/fund-usage',
                    arguments: DummyData.campaigns.first,
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.info_outline_rounded),
                  title: const Text('Tentang Bantu Kita'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () {
                    showAboutDialog(
                      context: context,
                      applicationName: 'Bantu Kita',
                      applicationVersion: '1.0.0',
                      children: const [
                        Text(
                          'Aplikasi donasi dan kepedulian sosial untuk menghubungkan donatur, relawan, dan panti asuhan secara transparan.',
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/login',
                (route) => false,
              );
            },
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.red,
              side: const BorderSide(color: Colors.red),
            ),
            icon: const Icon(Icons.logout_rounded),
            label: const Text('Keluar'),
          ),
        ],
      ),
    );
  }
}
