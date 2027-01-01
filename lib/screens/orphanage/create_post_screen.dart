import 'package:flutter/material.dart';
import '../../l10n/app_language.dart';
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

  String get _typeLabel => _type == 'Postingan'
      ? context.tr('Postingan', 'Post')
      : context.tr('Kebutuhan', 'Need');

  void _publish() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          context.tr(
            '$_typeLabel berhasil dipublikasikan!',
            '$_typeLabel published!',
          ),
        ),
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.tr('Tambah Postingan / Kebutuhan', 'Add Post / Need'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SegmentedButton<String>(
            segments: [
              ButtonSegment(
                value: 'Postingan',
                label: Text(context.tr('Postingan', 'Post')),
              ),
              ButtonSegment(
                value: 'Kebutuhan',
                label: Text(context.tr('Kebutuhan', 'Need')),
              ),
            ],
            selected: {_type},
            onSelectionChanged: (set) => setState(() => _type = set.first),
          ),
          const SizedBox(height: 16),
          Container(
            height: 160,
            decoration: BoxDecoration(
              color: context.colors.softBlue,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppTheme.primaryBlue),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.add_photo_alternate_outlined,
                  size: 44,
                  color: AppTheme.deepBlue,
                ),
                SizedBox(height: 8),
                Text(
                  context.tr('Pilih Foto atau Media', 'Choose Photo or Media'),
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
              labelText: context.tr('Deskripsi $_typeLabel', '$_typeLabel Description'),
              hintText: context.tr('Tulis informasi kegiatan atau kebutuhan panti...', 'Write about orphanage activities or needs...'),
            ),
          ),
          const SizedBox(height: 12),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(context.tr('Aktifkan AI Privasi', 'Enable AI Privacy')),
            subtitle: Text(
              context.tr('Otomatis menyamarkan wajah anak di bawah umur pada foto.', 'Automatically blur the faces of minors in photos.'),
              style: TextStyle(fontSize: 12),
            ),
            value: _aiPrivacy,
            onChanged: (v) => setState(() => _aiPrivacy = v),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _publish,
            child: Text(context.tr('Publikasikan $_typeLabel', 'Publish $_typeLabel')),
          ),
        ],
      ),
    );
  }
}
