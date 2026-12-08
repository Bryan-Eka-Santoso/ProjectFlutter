import 'package:shared_preferences/shared_preferences.dart';

/// Penyimpanan lokal kecil di perangkat (bukan data akun).
class AppPrefs {
  AppPrefs._(this._prefs);

  static const _onboardingSeenKey = 'onboarding_seen';

  final SharedPreferences _prefs;

  static Future<AppPrefs> load() async =>
      AppPrefs._(await SharedPreferences.getInstance());

  bool get onboardingSeen => _prefs.getBool(_onboardingSeenKey) ?? false;

  Future<void> markOnboardingSeen() => _prefs.setBool(_onboardingSeenKey, true);
}
