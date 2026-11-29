import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

/// Menggantikan TAMBAHPOSTINGAN, TAMBAHPOSTINGAN2, TAMBAHPOSTINGAN3, TAMBAHPOSTINGANLOAD.
class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  String _type = 'Postingan';
  bool _aiPrivacy = true;
  final TextEditingController _descController = TextEditingController();

  @override
  void dispose() {
    _descController.dispose();
    super.dispose();
  }

  void _publish() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$_type berhasil dipublikasikan!')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Postingan / Kebutuhan')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'Postingan', label: Text('Postingan')),
              ButtonSegment(value: 'Kebutuhan', label: Text('Kebutuhan')),
            ],
            selected: {_type},
            onSelectionChanged: (set) => setState(() => _type = set.first),
          ),
          const SizedBox(height: 16),
          Container(
            height: 160,
            decoration: BoxDecoration(
              color: AppTheme.softBlue,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppTheme.primaryBlue),
            ),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.add_photo_alternate_outlined,
                  size: 44,
                  color: AppTheme.deepBlue,
                ),
                SizedBox(height: 8),
                Text(
                  'Pilih Foto atau Media',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppTheme.deepBlue,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _descController,
            maxLines: 4,
            decoration: InputDecoration(
              labelText: 'Deskripsi $_type',
              hintText: 'Tulis informasi kegiatan atau kebutuhan panti...',
            ),
          ),
          const SizedBox(height: 12),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Aktifkan AI Privasi'),
            subtitle: const Text(
              'Otomatis menyamarkan wajah anak di bawah umur pada foto.',
              style: TextStyle(fontSize: 12),
            ),
            value: _aiPrivacy,
            onChanged: (v) => setState(() => _aiPrivacy = v),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _publish,
            child: Text('Publikasikan $_type'),
          ),
        ],
      ),
    );
  }
}
