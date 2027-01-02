import 'package:flutter/material.dart';

/// Warna netral yang berubah mengikuti mode terang / gelap.
///
/// Pakai di widget: `context.colors.textPrimary`, `context.colors.surface`, dst.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  final Color textPrimary;
  final Color textSecondary;
  final Color surface;
  final Color background;
  final Color border;

  /// Latar biru muda untuk ikon, chip, dan progress bar.
  final Color softBlue;

  const AppColors({
    required this.textPrimary,
    required this.textSecondary,
    required this.surface,
    required this.background,
    required this.border,
    required this.softBlue,
  });

  static const light = AppColors(
    textPrimary: Color(0xFF0A0D12),
    textSecondary: Color(0xFF535862),
    surface: Color(0xFFFFFFFF),
    background: Color(0xFFFAFAFA),
    border: Color(0xFFE9EAEB),
    softBlue: Color(0xFFEFF8FF),
  );

  static const dark = AppColors(
    textPrimary: Color(0xFFF5F5F6),
    textSecondary: Color(0xFFA4A7AE),
    surface: Color(0xFF16191F),
    background: Color(0xFF0C0E12),
    border: Color(0xFF2B2F37),
    softBlue: Color(0xFF162A45),
  );

  @override
  AppColors copyWith({
    Color? textPrimary,
    Color? textSecondary,
    Color? surface,
    Color? background,
    Color? border,
    Color? softBlue,
  }) {
    return AppColors(
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      surface: surface ?? this.surface,
      background: background ?? this.background,
      border: border ?? this.border,
      softBlue: softBlue ?? this.softBlue,
    );
  }

  @override
  AppColors lerp(AppColors? other, double t) {
    if (other == null) return this;
    return AppColors(
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      background: Color.lerp(background, other.background, t)!,
      border: Color.lerp(border, other.border, t)!,
      softBlue: Color.lerp(softBlue, other.softBlue, t)!,
    );
  }
}

extension AppColorsContext on BuildContext {
  /// Warna netral sesuai mode terang / gelap yang sedang aktif.
  AppColors get colors =>
      Theme.of(this).extension<AppColors>() ?? AppColors.light;
}

/// Warna dan tema utama aplikasi Bantu Kita (mengikuti desain Figma).
class AppTheme {
  // Warna brand: sama di mode terang maupun gelap.
  static const Color primaryBlue = Color(0xFF53B1FD);
  static const Color deepBlue = Color(0xFF1570EF);
  static const Color success = Color(0xFF12B76A);
  static const Color warning = Color(0xFFF79009);

  // Warna netral lama. Tidak ikut mode gelap, jadi pakai `context.colors`.
  @Deprecated('Pakai context.colors.softBlue supaya ikut mode gelap')
  static const Color softBlue = Color(0xFFEFF8FF);
  @Deprecated('Pakai context.colors.background supaya ikut mode gelap')
  static const Color background = Color(0xFFFAFAFA);
  @Deprecated('Pakai context.colors.surface supaya ikut mode gelap')
  static const Color surface = Color(0xFFFFFFFF);
  @Deprecated('Pakai context.colors.textPrimary supaya ikut mode gelap')
  static const Color textPrimary = Color(0xFF0A0D12);
  @Deprecated('Pakai context.colors.textSecondary supaya ikut mode gelap')
  static const Color textSecondary = Color(0xFF535862);
  @Deprecated('Pakai context.colors.border supaya ikut mode gelap')
  static const Color border = Color(0xFFE9EAEB);

  static const LinearGradient headerGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [primaryBlue, deepBlue],
  );

  static ThemeData get lightTheme => _build(Brightness.light, AppColors.light);

  static ThemeData get darkTheme => _build(Brightness.dark, AppColors.dark);

  static ThemeData _build(Brightness brightness, AppColors c) {
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: c.background,
      extensions: [c],
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryBlue,
        brightness: brightness,
        primary: deepBlue,
        secondary: primaryBlue,
        surface: c.surface,
        onSurface: c.textPrimary,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: c.surface,
        foregroundColor: c.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: c.textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
      ),
      cardTheme: CardThemeData(
        color: c.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: c.border),
        ),
      ),
      dividerTheme: DividerThemeData(color: c.border),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: c.surface,
        indicatorColor: c.softBlue,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: deepBlue,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: brightness == Brightness.dark
              ? primaryBlue
              : deepBlue,
          side: BorderSide(
            color: brightness == Brightness.dark ? primaryBlue : deepBlue,
          ),
          minimumSize: const Size(double.infinity, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: c.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: c.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: c.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: deepBlue, width: 1.5),
        ),
      ),
    );
  }
}
