import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' show FirebaseAuth;
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
import 'l10n/app_language.dart';
import 'providers/auth_provider.dart';
import 'providers/settings_provider.dart';
import 'routes/app_routes.dart';
import 'services/app_prefs.dart';
import 'theme/app_theme.dart';

/// Jalankan dengan `--dart-define=USE_FIREBASE_EMULATOR=true` untuk memakai
/// Firebase Emulator di laptop (data tes tidak masuk ke database asli).
const _useEmulator = bool.fromEnvironment('USE_FIREBASE_EMULATOR');

/// Alamat laptop dilihat dari emulator Android adalah 10.0.2.2.
const _emulatorHost = String.fromEnvironment(
  'FIREBASE_EMULATOR_HOST',
  defaultValue: '10.0.2.2',
);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  if (_useEmulator) {
    await FirebaseAuth.instance.useAuthEmulator(_emulatorHost, 9099);
    FirebaseFirestore.instance.useFirestoreEmulator(_emulatorHost, 8080);
  }
  final prefs = await AppPrefs.load();
  final settings = SettingsProvider(prefs);

  runApp(
    MultiProvider(
      providers: [
        Provider<AppPrefs>.value(value: prefs),
        ChangeNotifierProvider.value(value: settings),
        ChangeNotifierProvider(
          create: (_) =>
              AuthProvider(onSettingsLoaded: settings.applyFromAccount),
        ),
      ],
      child: const BantuKitaApp(),
    ),
  );
}

class BantuKitaApp extends StatelessWidget {
  const BantuKitaApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bantu Kita',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: settings.darkMode ? ThemeMode.dark : ThemeMode.light,
      locale: Locale(settings.language),
      supportedLocales: const [Locale('id'), Locale('en')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      builder: (context, child) =>
          AppLanguage(code: settings.language, child: child!),
      // Mulai dari '/' (= splash). Jangan pakai initialRoute: '/splash',
      // karena Flutter akan memasang '/' di bawahnya sehingga ada 2 splash.
      initialRoute: '/',
      onGenerateRoute: AppRoutes.onGenerateRoute,
    );
  }
}
