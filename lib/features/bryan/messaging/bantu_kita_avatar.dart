import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';

/// Avatar serbaguna Bantu Kita untuk seluruh layar Messaging, Friends, Communities,
/// Notifications, dan Home.
///
/// Prioritas gambar:
/// 1. [assetPath] (demo/local asset)
/// 2. [networkUrl] (`orphanages/{id}.photoUrl`, `users/{uid}.photoUrl`, Storage URL)
/// 3. [photoBase64] (`profiles/{uid}.photoBase64` Spark mode)
/// 4. Fallback inisial nama atau [fallbackIcon] dengan warna konsisten.
class BantuKitaAvatar extends StatelessWidget {
  final String name;
  final String? networkUrl;
  final String? photoBase64;
  final String? assetPath;
  final double size;
  final double? borderRadius;
  final IconData? fallbackIcon;
  final bool isOnline;
  final bool showBorder;

  const BantuKitaAvatar({
    super.key,
    required this.name,
    this.networkUrl,
    this.photoBase64,
    this.assetPath,
    this.size = 48,
    this.borderRadius,
    this.fallbackIcon,
    this.isOnline = false,
    this.showBorder = false,
  });

  static String initialsOf(String name) {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) {
      return parts.first.substring(0, parts.first.length >= 2 ? 2 : 1).toUpperCase();
    }
    return '${parts.first[0]}${parts[1][0]}'.toUpperCase();
  }

  static Color _colorFor(String seed) {
    const palette = [
      Color(0xFF1570EF),
      Color(0xFF0BA5EC),
      Color(0xFF12B76A),
      Color(0xFF7A5AF8),
      Color(0xFFEE46BC),
      Color(0xFFF79009),
      Color(0xFF0E9384),
    ];
    final hash = seed.codeUnits.fold<int>(0, (acc, c) => acc + c);
    return palette[hash % palette.length];
  }

  static Uint8List? _decodeBase64(String? value) {
    if (value == null || value.isEmpty) return null;
    try {
      return base64Decode(value);
    } on FormatException {
      return null;
    }
  }

  Widget _buildFallback(BuildContext context) {
    final bg = _colorFor(name.isEmpty ? 'BK' : name);
    return Container(
      width: size,
      height: size,
      color: bg.withValues(alpha: 0.16),
      alignment: Alignment.center,
      child: fallbackIcon != null && name.trim().isEmpty
          ? Icon(fallbackIcon, size: size * 0.5, color: bg)
          : (fallbackIcon != null &&
                    (assetPath == null || assetPath!.isEmpty) &&
                    (networkUrl == null || networkUrl!.isEmpty) &&
                    (photoBase64 == null || photoBase64!.isEmpty))
          ? Icon(fallbackIcon, size: size * 0.48, color: bg)
          : Text(
              initialsOf(name),
              style: TextStyle(
                color: bg,
                fontWeight: FontWeight.w800,
                fontSize: size * 0.34,
              ),
            ),
    );
  }

  Widget _buildImage(BuildContext context) {
    if (assetPath != null && assetPath!.isNotEmpty) {
      return Image.asset(
        assetPath!,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => _buildFallback(context),
      );
    }
    if (networkUrl != null && networkUrl!.trim().isNotEmpty) {
      return Image.network(
        networkUrl!.trim(),
        width: size,
        height: size,
        fit: BoxFit.cover,
        loadingBuilder: (_, child, progress) {
          if (progress == null) return child;
          return Container(
            width: size,
            height: size,
            color: context.colors.softBlue,
            alignment: Alignment.center,
            child: SizedBox(
              width: size * 0.32,
              height: size * 0.32,
              child: const CircularProgressIndicator(strokeWidth: 2),
            ),
          );
        },
        errorBuilder: (_, _, _) => _buildFallback(context),
      );
    }
    final bytes = _decodeBase64(photoBase64);
    if (bytes != null) {
      return Image.memory(
        bytes,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => _buildFallback(context),
      );
    }
    return _buildFallback(context);
  }

  @override
  Widget build(BuildContext context) {
    final radius = borderRadius != null
        ? BorderRadius.circular(borderRadius!)
        : BorderRadius.circular(size / 2);

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              borderRadius: radius,
              border: showBorder
                  ? Border.all(color: context.colors.border, width: 1.5)
                  : null,
            ),
            child: ClipRRect(
              borderRadius: radius,
              child: _buildImage(context),
            ),
          ),
          if (isOnline)
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                width: (size * 0.28).clamp(10.0, 14.0),
                height: (size * 0.28).clamp(10.0, 14.0),
                decoration: BoxDecoration(
                  color: AppTheme.success,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: context.colors.surface,
                    width: 2,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
