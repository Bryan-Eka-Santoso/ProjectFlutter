import 'package:flutter/material.dart';
import '../../data/dummy_data.dart';
import '../../theme/app_theme.dart';

/// Menggantikan EDITAKUN.
class EditAccountScreen extends StatefulWidget {
  const EditAccountScreen({super.key});

  @override
  State<EditAccountScreen> createState() => _EditAccountScreenState();
}

class _EditAccountScreenState extends State<EditAccountScreen> {
  final _nameCtrl = TextEditingController(text: DummyData.userName);
  final _nikCtrl = TextEditingController(text: '1234561234561122');
  final _emailCtrl = TextEditingController(text: DummyData.userEmail);
  final _phoneCtrl = TextEditingController(text: DummyData.userPhone);

  @override
  void dispose() {
    _nameCtrl.dispose();
    _nikCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Informasi Akun')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 40,
                  backgroundColor: AppTheme.softBlue,
                  child: Icon(
                    Icons.person_rounded,
                    size: 44,
                    color: AppTheme.deepBlue,
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text('Edit Foto Profil'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _nameCtrl,
            decoration: const InputDecoration(
              labelText: 'Nama Lengkap (sesuai KTP)',
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _nikCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'NIK (Nomor Induk Kependudukan)',
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _emailCtrl,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(labelText: 'Email'),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _phoneCtrl,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(labelText: 'Nomor Ponsel'),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Perubahan akun disimpan.')),
              );
              Navigator.pop(context);
            },
            child: const Text('Simpan Perubahan'),
          ),
        ],
      ),
    );
  }
}
