import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/foundation.dart' show compute;
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';

/// Firestore doc limit: 1 MiB. Keep one JPEG safely below 560,000 Base64 chars.
const maxFirestorePhotoChars = 560000;
const _maxInputBytes = 8 * 1024 * 1024;
const _maxJpegBytes = 420000;

/// Encode in a worker isolate. New RGB canvas discards EXIF/GPS and other metadata.
String encodeFirestorePhoto(Uint8List bytes) {
  if (bytes.isEmpty || bytes.length > _maxInputBytes) {
    throw ArgumentError('Pilih foto JPEG/PNG dengan ukuran maksimal 8 MB.');
  }
  final jpeg = bytes.length >= 3 && bytes[0] == 255 && bytes[1] == 216 && bytes[2] == 255;
  final png = bytes.length >= 8 && bytes[0] == 137 && bytes[1] == 80 &&
      bytes[2] == 78 && bytes[3] == 71;
  if (!jpeg && !png) throw ArgumentError('Gunakan foto JPEG atau PNG.');
  final decoded = jpeg ? img.decodeJpg(bytes) : img.decodePng(bytes);
  if (decoded == null) throw ArgumentError('Foto rusak atau tidak dapat dibaca.');
  var source = img.bakeOrientation(decoded);
  // Preserve proportions, including landscape documents or tall receipts.
  if (source.width > 1280 || source.height > 1280) {
    source = source.width >= source.height
        ? img.copyResize(source, width: 1280)
        : img.copyResize(source, height: 1280);
  }
  // Copy onto clean white RGB canvas: no original metadata or alpha.
  var canvas = img.Image(width: source.width, height: source.height, numChannels: 3);
  img.fill(canvas, color: img.ColorRgb8(255, 255, 255));
  img.compositeImage(canvas, source);
  for (var attempt = 0; attempt < 5; attempt++) {
    for (final quality in [82, 70, 55, 40]) {
      final encoded = img.encodeJpg(canvas, quality: quality);
      if (encoded.length <= _maxJpegBytes) {
        final value = base64Encode(encoded);
        if (value.length <= maxFirestorePhotoChars) return value;
      }
    }
    final width = (canvas.width * 0.75).round().clamp(1, 1280).toInt();
    canvas = img.copyResize(canvas, width: width);
  }
  throw ArgumentError('Foto terlalu besar. Pilih gambar yang lebih sederhana/kecil.');
}

class FirestorePhotoService {
  static Future<String> encode(XFile file) async {
    if (await file.length() > _maxInputBytes) {
      throw ArgumentError('Ukuran foto maksimal 8 MB.');
    }
    final bytes = await file.readAsBytes();
    return compute(encodeFirestorePhoto, bytes);
  }

  /// Bounds for non-photo fields prevent unexpectedly large documents.
  static void validateText(String value, String label, {int maxChars = 4000}) {
    if (value.trim().length > maxChars) {
      throw ArgumentError('$label maksimal $maxChars karakter.');
    }
  }
}
