import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_language.dart';
import '../../providers/auth_provider.dart';
import '../../utils/validators.dart';
import '../../widgets/user_avatar.dart';

/// Menggantikan EDITAKUN.
class EditAccountScreen extends StatefulWidget {
  const EditAccountScreen({super.key});

  @override
  State<EditAccountScreen> createState() => _EditAccountScreenState();
}

class _EditAccountScreenState extends State<EditAccountScreen> {
  /// Foto dikecilkan supaya muat di dokumen Firestore (batas 1 MB).
  static const _maxPhotoSize = 320.0;
  static const _maxPhotoBytes = 300 * 1024;

  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _nikCtrl;
  late final TextEditingController _emailCtrl;
  late final TextEditingController _phoneCtrl;
  bool _isSaving = false;
  bool _isUploadingPhoto = false;

  @override
  void initState() {
    super.initState();
    final auth = context.read<AuthProvider>();
    final user = auth.user;
    _nameCtrl = TextEditingController(text: user?.name ?? '');
    _nikCtrl = TextEditingController(text: user?.nik ?? '');
    _emailCtrl = TextEditingController(text: auth.email);
    _phoneCtrl = TextEditingController(text: user?.phone ?? '');
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _nikCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _pickPhoto() async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: Text(
                context.tr('Pilih dari Galeri', 'Choose from Gallery'),
              ),
              onTap: () => Navigator.pop(ctx, ImageSource.gallery),
            ),
            ListTile(
              leading: const Icon(Icons.photo_camera_outlined),
              title: Text(context.tr('Ambil Foto', 'Take Photo')),
              onTap: () => Navigator.pop(ctx, ImageSource.camera),
            ),
          ],
        ),
      ),
    );
    if (source == null || !mounted) return;

    final auth = context.read<AuthProvider>();
    try {
      final picked = await ImagePicker().pickImage(
        source: source,
        maxWidth: _maxPhotoSize,
        maxHeight: _maxPhotoSize,
        imageQuality: 70,
      );
      if (picked == null) return;
      setState(() => _isUploadingPhoto = true);
      final bytes = await picked.readAsBytes();
      if (bytes.length > _maxPhotoBytes) {
        _showMessage(
          context.tr(
            'Foto terlalu besar, coba foto lain.',
            'Photo is too large, try another one.',
          ),
        );
        return;
      }
      await auth.updatePhoto(base64Encode(bytes));
      _showMessage(
        context.tr('Foto profil diperbarui.', 'Profile photo updated.'),
      );
    } catch (e) {
      _showMessage(
        context.tr('Gagal mengganti foto: $e', 'Failed to change photo: $e'),
      );
    } finally {
      if (mounted) setState(() => _isUploadingPhoto = false);
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    setState(() => _isSaving = true);
    try {
      await context.read<AuthProvider>().updateProfile(
        name: _nameCtrl.text.trim(),
        phone: _phoneCtrl.text.replaceAll(RegExp(r'[\s-]'), ''),
        nik: _nikCtrl.text.trim(),
      );
      if (!mounted) return;
      _showMessage(
        context.tr('Perubahan akun disimpan.', 'Account changes saved.'),
      );
      Navigator.pop(context);
    } catch (e) {
      _showMessage(context.tr('Gagal menyimpan: $e', 'Failed to save: $e'));
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final photo = context.select<AuthProvider, String?>(
      (auth) => auth.user?.photoBase64,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('Edit Informasi Akun', 'Edit Account Info')),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Center(
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      UserAvatar(photoBase64: photo, radius: 40),
                      if (_isUploadingPhoto)
                        const SizedBox(
                          width: 80,
                          height: 80,
                          child: CircularProgressIndicator(strokeWidth: 2.5),
                        ),
                    ],
                  ),
                  TextButton(
                    onPressed: _isUploadingPhoto ? null : _pickPhoto,
                    child: Text(
                      context.tr('Edit Foto Profil', 'Edit Profile Photo'),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _nameCtrl,
              textCapitalization: TextCapitalization.words,
              validator: (v) => Validators.required(
                v,
                context.tr('Nama lengkap', 'Full name'),
              ),
              decoration: InputDecoration(
                labelText: context.tr(
                  'Nama Lengkap (sesuai KTP)',
                  'Full Name (as on ID card)',
                ),
              ),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _nikCtrl,
              keyboardType: TextInputType.number,
              maxLength: 16,
              validator: Validators.nik,
              decoration: InputDecoration(
                labelText: context.tr(
                  'NIK (Nomor Induk Kependudukan)',
                  'NIK (National ID Number)',
                ),
                counterText: '',
              ),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _emailCtrl,
              readOnly: true,
              enabled: false,
              decoration: InputDecoration(
                labelText: 'Email',
                helperText: context.tr(
                  'Email dipakai untuk masuk dan tidak bisa diubah.',
                  'Email is used to sign in and cannot be changed.',
                ),
              ),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _phoneCtrl,
              keyboardType: TextInputType.phone,
              validator: Validators.phone,
              decoration: InputDecoration(
                labelText: context.tr('Nomor Ponsel', 'Phone Number'),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _isSaving ? null : _save,
              child: _isSaving
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2.5,
                      ),
                    )
                  : Text(context.tr('Simpan Perubahan', 'Save Changes')),
            ),
          ],
        ),
      ),
    );
  }
}
