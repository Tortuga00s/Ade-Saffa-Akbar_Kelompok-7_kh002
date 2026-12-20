import 'package:geolocator/geolocator.dart';

class LocationResult {
  final double latitude;
  final double longitude;
  final bool isFallback;
  final String? message;

  const LocationResult({
    required this.latitude,
    required this.longitude,
    this.isFallback = false,
    this.message,
  });
}

class LocationService {
  /// Mengambil titik koordinat GPS laboratorium menggunakan Geolocator (LBS).
  /// Jika layanan lokasi nonaktif atau izin ditolak, mengembalikan koordinat
  /// fallback laboratorium kampus disertai pesan penjelasan.
  Future<LocationResult> getCurrentLabLocation() async {
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return const LocationResult(
          latitude: -6.200000,
          longitude: 106.816666,
          isFallback: true,
          message: 'GPS tidak aktif, menggunakan koordinat default Lab Kampus',
        );
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return const LocationResult(
            latitude: -6.200000,
            longitude: 106.816666,
            isFallback: true,
            message: 'Izin lokasi ditolak, menggunakan koordinat default Lab',
          );
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return const LocationResult(
          latitude: -6.200000,
          longitude: 106.816666,
          isFallback: true,
          message:
              'Izin lokasi ditolak permanen, menggunakan koordinat default Lab',
        );
      }

      final lastKnown = await Geolocator.getLastKnownPosition();
      if (lastKnown != null) {
        return LocationResult(
          latitude: lastKnown.latitude,
          longitude: lastKnown.longitude,
        );
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.medium,
          timeLimit: Duration(seconds: 3),
        ),
      );

      return LocationResult(
        latitude: position.latitude,
        longitude: position.longitude,
      );
    } catch (_) {
      return const LocationResult(
        latitude: -6.200000,
        longitude: 106.816666,
        isFallback: true,
        message: 'Gagal membaca GPS, menggunakan koordinat default Lab Kampus',
      );
    }
  }
}
