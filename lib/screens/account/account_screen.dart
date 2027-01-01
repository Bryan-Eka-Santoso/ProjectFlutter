import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_language.dart';
import '../../data/dummy_data.dart';
import '../../models/app_user.dart';
import '../../providers/auth_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';
import '../../widgets/user_avatar.dart';

/// Menggantikan AKUN & AKUNPANTIASUHAN (bisa switch mode Donatur / Panti Asuhan).
class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  bool _isSwitchingRole = false;

  Future<void> _setOrphanageMode(bool value) async {
    setState(() => _isSwitchingRole = true);
    try {
      await context.read<AuthProvider>().setRole(
        value ? UserRole.orphanage : UserRole.donor,
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            context.tr('Gagal mengganti mode: $e', 'Failed to switch mode: $e'),
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _isSwitchingRole = false);
    }
  }

  Future<void> _signOut() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(context.tr('Keluar dari akun?', 'Sign out?')),
        content: Text(
          context.tr(
            'Kamu perlu masuk lagi untuk memakai Bantu Kita.',
            'You will need to sign in again to use Bantu Kita.',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(context.tr('Batal', 'Cancel')),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: Text(context.tr('Keluar', 'Sign Out')),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await context.read<AuthProvider>().signOut();
    if (!mounted) return;
    Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final user = auth.user;
    final isOrphanageMode = user?.isOrphanage ?? false;
    return Scaffold(
      appBar: AppBar(title: Text(context.tr('Akun', 'Account'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  UserAvatar(
                    photoBase64: isOrphanageMode ? null : user?.photoBase64,
                    fallbackIcon: isOrphanageMode
                        ? Icons.home_work_rounded
                        : Icons.person_rounded,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (isOrphanageMode)
                          const VerifiedBadge(label: DummyData.orphanageName)
                        else
                          Text(
                            user?.name ?? '',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        const SizedBox(height: 2),
                        Text(
                          isOrphanageMode
                              ? context.tr(
                                  'Mode Akun Panti Asuhan',
                                  'Orphanage Account Mode',
                                )
                              : auth.email,
                          style: TextStyle(
                            fontSize: 12,
                            color: context.colors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        isOrphanageMode
                            ? '/orphanage-profile'
                            : '/edit-account',
                      );
                    },
                    child: Text(
                      isOrphanageMode
                          ? context.tr('Lihat Profil', 'View Profile')
                          : 'Edit',
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: SwitchListTile(
              title: Text(
                context.tr(
                  'Beralih ke Mode Panti Asuhan',
                  'Switch to Orphanage Mode',
                ),
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                context.tr(
                  'Kelola profil, postingan, dan kebutuhan panti',
                  'Manage the orphanage profile, posts, and needs',
                ),
                style: TextStyle(fontSize: 12),
              ),
              value: isOrphanageMode,
              onChanged: user == null || _isSwitchingRole
                  ? null
                  : _setOrphanageMode,
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.edit_outlined),
                  title: Text(
                    context.tr('Edit Informasi Akun', 'Edit Account Info'),
                  ),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => Navigator.pushNamed(context, '/edit-account'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.home_work_outlined),
                  title: Text(
                    context.tr('Profil Panti Asuhan', 'Orphanage Profile'),
                  ),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () =>
                      Navigator.pushNamed(context, '/orphanage-profile'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.settings_outlined),
                  title: Text(context.tr('Pengaturan', 'Settings')),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => Navigator.pushNamed(context, '/settings'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.verified_user_outlined),
                  title: Text(
                    context.tr(
                      'Akuntabilitas & Transparansi',
                      'Accountability & Transparency',
                    ),
                  ),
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
                  title: Text(
                    context.tr('Tentang Bantu Kita', 'About Bantu Kita'),
                  ),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () {
                    showAboutDialog(
                      context: context,
                      applicationName: 'Bantu Kita',
                      applicationVersion: '1.0.0',
                      children: [
                        Text(
                          context.tr(
                            'Aplikasi donasi dan kepedulian sosial untuk menghubungkan donatur, relawan, dan panti asuhan secara transparan.',
                            'A donation and social care app that transparently connects donors, volunteers, and orphanages.',
                          ),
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
            onPressed: _signOut,
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.red,
              side: const BorderSide(color: Colors.red),
            ),
            icon: const Icon(Icons.logout_rounded),
            label: Text(context.tr('Keluar', 'Sign Out')),
          ),
        ],
      ),
    );
  }
}
