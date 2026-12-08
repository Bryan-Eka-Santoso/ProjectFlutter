/// Validasi input form yang dipakai di beberapa layar.
class Validators {
  Validators._();

  static final _emailRegex = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');

  static String? required(String? value, String label) {
    if (value == null || value.trim().isEmpty) return '$label wajib diisi.';
    return null;
  }

  static String? email(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Email wajib diisi.';
    if (!_emailRegex.hasMatch(v)) return 'Format email tidak valid.';
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) return 'Password wajib diisi.';
    if (value.length < 6) return 'Password minimal 6 karakter.';
    return null;
  }

  /// Nomor HP Indonesia: 10–14 digit, boleh diawali 0, 62, atau +62.
  static String? phone(String? value, {bool requiredField = true}) {
    final v = (value ?? '').replaceAll(RegExp(r'[\s-]'), '');
    if (v.isEmpty) return requiredField ? 'Nomor ponsel wajib diisi.' : null;
    if (!RegExp(r'^(\+62|62|0)8\d{8,11}$').hasMatch(v)) {
      return 'Nomor ponsel tidak valid (contoh: 081234567890).';
    }
    return null;
  }

  /// NIK boleh kosong; kalau diisi harus 16 digit angka.
  static String? nik(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return null;
    if (!RegExp(r'^\d{16}$').hasMatch(v)) return 'NIK harus 16 digit angka.';
    return null;
  }
}
