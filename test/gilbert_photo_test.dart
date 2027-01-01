import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import '../lib/services/firestore_photo_service.dart';

void main() {
  test('JPEG and PNG produce bounded Base64 JPEG', () {
    final source = img.Image(width: 1800, height: 900);
    img.fill(source, color: img.ColorRgb8(20, 120, 230));
    for (final bytes in [img.encodeJpg(source), img.encodePng(source)]) {
      final text = encodeFirestorePhoto(bytes);
      expect(text.length, lessThanOrEqualTo(maxFirestorePhotoChars));
      final result = img.decodeJpg(base64Decode(text));
      expect(result, isNotNull);
      expect(result!.width, lessThanOrEqualTo(1280));
      expect(result.height, lessThanOrEqualTo(1280));
      expect(result.width / result.height, closeTo(2.0, 0.03));
    }
  });
  test('Detailed photo remains below the Firestore budget', () {
    final random = Random(2027);
    final source = img.Image(width: 900, height: 1200);
    for (var y = 0; y < source.height; y++) {
      for (var x = 0; x < source.width; x++) {
        source.setPixelRgb(x, y, random.nextInt(256), random.nextInt(256), random.nextInt(256));
      }
    }
    final text = encodeFirestorePhoto(img.encodePng(source));
    expect(text.length, lessThanOrEqualTo(maxFirestorePhotoChars));
    expect(img.decodeJpg(base64Decode(text)), isNotNull);
  });
  test('Invalid file and long text fail before Firestore write', () {
    expect(() => encodeFirestorePhoto(Uint8List.fromList([1, 2, 3])), throwsArgumentError);
    expect(() => FirestorePhotoService.validateText('ABCDE', 'Test', maxChars: 4), throwsArgumentError);
  });
}
