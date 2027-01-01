import 'package:flutter/widgets.dart';

/// Menyimpan bahasa aktif ('id' atau 'en') untuk seluruh app.
///
/// Dipasang di `MaterialApp.builder`, jadi semua layar ikut berganti
/// bahasa begitu pengaturan diubah.
class AppLanguage extends InheritedWidget {
  const AppLanguage({super.key, required this.code, required super.child});

  final String code;

  static String codeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppLanguage>()?.code ?? 'id';

  @override
  bool updateShouldNotify(AppLanguage oldWidget) => oldWidget.code != code;
}

extension AppLanguageContext on BuildContext {
  bool get isEnglish => AppLanguage.codeOf(this) == 'en';

  /// Pilih teks sesuai bahasa aktif: `context.tr('Masuk', 'Sign In')`.
  ///
  /// Jangan dipanggil di `initState`; pakai di `build` atau callback.
  String tr(String id, String en) => isEnglish ? en : id;
}

/// Bahasa aktif untuk kode di luar widget (validator, pesan error service).
///
/// Diperbarui otomatis oleh `SettingsProvider`.
class AppStrings {
  AppStrings._();

  static String language = 'id';

  static bool get isEnglish => language == 'en';

  static String tr(String id, String en) => isEnglish ? en : id;
}
