import 'package:flutter/material.dart';
import 'routes/app_routes.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const BantuKitaApp());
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
