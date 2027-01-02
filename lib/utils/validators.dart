import '../l10n/app_language.dart';

/// Validasi input form yang dipakai di beberapa layar.
class Validators {
  Validators._();

  static final _emailRegex = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');

  static String? required(String? value, String label) {
    if (value == null || value.trim().isEmpty)
      return AppStrings.tr('$label wajib diisi.', '$label is required.');
    return null;
  }

  static String? email(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty)
      return AppStrings.tr('Email wajib diisi.', 'Email is required.');
    if (!_emailRegex.hasMatch(v))
      return AppStrings.tr(
        'Format email tidak valid.',
        'Invalid email format.',
      );
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty)
      return AppStrings.tr('Password wajib diisi.', 'Password is required.');
    if (value.length < 6)
      return AppStrings.tr(
        'Password minimal 6 karakter.',
        'Password must be at least 6 characters.',
      );
    return null;
  }

  /// Nomor HP Indonesia: 10–14 digit, boleh diawali 0, 62, atau +62.
  static String? phone(String? value, {bool requiredField = true}) {
    final v = (value ?? '').replaceAll(RegExp(r'[\s-]'), '');
    if (v.isEmpty)
      return requiredField
          ? AppStrings.tr(
              'Nomor ponsel wajib diisi.',
              'Phone number is required.',
            )
          : null;
    if (!RegExp(r'^(\+62|62|0)8\d{8,11}$').hasMatch(v)) {
      return AppStrings.tr(
        'Nomor ponsel tidak valid (contoh: 081234567890).',
        'Invalid phone number (e.g. 081234567890).',
      );
    }
    return null;
  }

  /// NIK boleh kosong; kalau diisi harus 16 digit angka.
  static String? nik(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return null;
    if (!RegExp(r'^\d{16}$').hasMatch(v))
      return AppStrings.tr(
        'NIK harus 16 digit angka.',
        'NIK must be 16 digits.',
      );
    return null;
  }
}
