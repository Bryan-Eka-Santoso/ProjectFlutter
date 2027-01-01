import 'package:geolocator/geolocator.dart';
import '../models/orphanage.dart';

class LocationService {
  Future<Position> currentPosition() async {
    if (!await Geolocator.isLocationServiceEnabled()) throw StateError('Aktifkan GPS terlebih dahulu.');
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.deniedForever) throw StateError('Izin lokasi ditolak permanen. Buka pengaturan aplikasi.');
    if (permission == LocationPermission.denied) throw StateError('Izin lokasi diperlukan untuk mengurutkan panti.');
    return Geolocator.getCurrentPosition().timeout(const Duration(seconds: 20));
  }
  double? distanceKm(Position position, Orphanage p) {
    if (p.lat == null || p.lng == null) return null;
    return Geolocator.distanceBetween(position.latitude, position.longitude, p.lat!, p.lng!) / 1000;
  }
}
