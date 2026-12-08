import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
import 'providers/auth_provider.dart';
import 'routes/app_routes.dart';
import 'services/app_prefs.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  final prefs = await AppPrefs.load();

  runApp(
    MultiProvider(
      providers: [
        Provider<AppPrefs>.value(value: prefs),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      child: const BantuKitaApp(),
    ),
  );
}

class BantuKitaApp extends StatelessWidget {
  const BantuKitaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bantu Kita',
      theme: AppTheme.lightTheme,
      initialRoute: '/splash',
      onGenerateRoute: AppRoutes.onGenerateRoute,
    );
  }
}
