import 'package:shared_preferences/shared_preferences.dart';
import '../models/app_user.dart';

/// Penyimpanan lokal kecil di perangkat (bukan data akun).
class AppPrefs {
  AppPrefs._(this._prefs);

  static const _onboardingSeenKey = 'onboarding_seen';
  static const _languageKey = 'settings_lang';
  static const _darkModeKey = 'settings_dark_mode';
  static const _anonDefaultKey = 'settings_anon_default';

  final SharedPreferences _prefs;

  static Future<AppPrefs> load() async =>
      AppPrefs._(await SharedPreferences.getInstance());

  bool get onboardingSeen => _prefs.getBool(_onboardingSeenKey) ?? false;

  Future<void> markOnboardingSeen() => _prefs.setBool(_onboardingSeenKey, true);

  /// Pengaturan terakhir di perangkat ini, supaya tema & bahasa sudah benar
  /// sejak app dibuka (sebelum data akun selesai dimuat).
  UserSettings get settings => UserSettings(
    language: _prefs.getString(_languageKey) ?? 'id',
    darkMode: _prefs.getBool(_darkModeKey) ?? false,
    anonDefault: _prefs.getBool(_anonDefaultKey) ?? false,
  );

  Future<void> saveSettings(UserSettings settings) async {
    await _prefs.setString(_languageKey, settings.language);
    await _prefs.setBool(_darkModeKey, settings.darkMode);
    await _prefs.setBool(_anonDefaultKey, settings.anonDefault);
  }
}
