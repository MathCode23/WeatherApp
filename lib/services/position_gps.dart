import 'package:geolocator/geolocator.dart';

enum GpsStatus { ok, serviceDisabled, denied, deniedForever, error }

class GpsResult {
  final GpsStatus status;
  final Position? position; // null unless status == ok

  const GpsResult(this.status, [this.position]);
}

Future<GpsResult> readGps() async {
  if (!await Geolocator.isLocationServiceEnabled()) {
    return const GpsResult(GpsStatus.serviceDisabled);
  }
  var permission = await Geolocator.checkPermission();
  
  if (permission == LocationPermission.deniedForever) {
    return GpsResult(GpsStatus.deniedForever);
  }

  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.deniedForever) {
      return GpsResult(GpsStatus.deniedForever);
    }
    if (permission == LocationPermission.denied) {
      return GpsResult(GpsStatus.denied);
    }
  }

  try {
    final position = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.medium,
        timeLimit: Duration(seconds: 10),
      ),
    );
    return GpsResult(GpsStatus.ok, position);
  } catch (e) {
    return GpsResult(GpsStatus.error);
  }
}