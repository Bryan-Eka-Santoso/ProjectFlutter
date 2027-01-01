import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import '../l10n/app_language.dart';
import '../models/app_user.dart';
import '../services/app_prefs.dart';

/// Pengaturan yang sedang berlaku (bahasa, mode gelap, donasi anonim).
///
/// Sumber utamanya `users/{uid}.settings` di Firestore; salinannya disimpan
/// di perangkat supaya tetap berlaku sebelum login dan saat offline.
class SettingsProvider extends ChangeNotifier {
  SettingsProvider(this._prefs) : _settings = _prefs.settings {
    _applyLanguage();
  }

  final AppPrefs _prefs;
  UserSettings _settings;

  UserSettings get settings => _settings;
  String get language => _settings.language;
  bool get darkMode => _settings.darkMode;
  bool get anonDefault => _settings.anonDefault;

  /// Ubah pengaturan di perangkat. Penyimpanan ke akun dilakukan terpisah
  /// lewat `AuthProvider.updateSettings`.
  Future<void> update(UserSettings settings) async {
    if (_same(settings)) return;
    _settings = settings;
    _applyLanguage();
    notifyListeners();
    await _prefs.saveSettings(settings);
  }

  /// Dipanggil saat data akun dari Firestore dimuat atau berubah.
  void applyFromAccount(UserSettings settings) {
    if (_same(settings)) return;
    _settings = settings;
    _applyLanguage();
    notifyListeners();
    _prefs.saveSettings(settings);
  }

  /// Bahasa untuk validator, pesan error, dan email dari Firebase Auth.
  void _applyLanguage() {
    AppStrings.language = _settings.language;
    FirebaseAuth.instance.setLanguageCode(_settings.language);
  }

  bool _same(UserSettings other) =>
      other.language == _settings.language &&
      other.darkMode == _settings.darkMode &&
      other.anonDefault == _settings.anonDefault;
}
