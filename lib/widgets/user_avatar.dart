import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Avatar bulat dari foto base64; ikon default kalau belum ada foto.
class UserAvatar extends StatelessWidget {
  final String? photoBase64;
  final double radius;
  final IconData fallbackIcon;

  const UserAvatar({
    super.key,
    required this.photoBase64,
    this.radius = 28,
    this.fallbackIcon = Icons.person_rounded,
  });

  @override
  Widget build(BuildContext context) {
    final bytes = _decode(photoBase64);
    return CircleAvatar(
      radius: radius,
      backgroundColor: context.colors.softBlue,
      backgroundImage: bytes == null ? null : MemoryImage(bytes),
      child: bytes == null
          ? Icon(fallbackIcon, size: radius * 1.08, color: AppTheme.deepBlue)
          : null,
    );
  }

  static Uint8List? _decode(String? value) {
    if (value == null || value.isEmpty) return null;
    try {
      return base64Decode(value);
    } on FormatException {
      return null;
    }
  }
}
