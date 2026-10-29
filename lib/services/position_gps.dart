import 'package:geolocator/geolocator.dart';
import 'package:weather_app/models/position_gps.dart';
import 'package:weather_app/services/storage_position.dart';

enum GpsStatus { ok, serviceDisabled, denied, deniedForever, error, cached }

class GpsResult {
  final GpsStatus status;
  final PositionGPS? position; // null unless status == ok

  const GpsResult(this.status, [this.position]);
}

Future<GpsResult> readGps() async {
  if (!await Geolocator.isLocationServiceEnabled()) {
    final PositionGPS? savedPosition = await loadPosition();
    if (savedPosition != null) {
      return GpsResult(GpsStatus.cached, savedPosition);
    }
    return const GpsResult(GpsStatus.serviceDisabled);
  }
  
  var permission = await Geolocator.checkPermission();

  if (permission == LocationPermission.deniedForever) {
    final PositionGPS? savedPosition = await loadPosition();
    if (savedPosition != null) {
      return GpsResult(GpsStatus.cached, savedPosition);
    }
    return const GpsResult(GpsStatus.deniedForever);
  }

  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.deniedForever) {
      final PositionGPS? savedPosition = await loadPosition();
      if (savedPosition != null) {
        return GpsResult(GpsStatus.cached, savedPosition);
      }
      return const GpsResult(GpsStatus.deniedForever);
    }
    if (permission == LocationPermission.denied) {
      final PositionGPS? savedPosition = await loadPosition();
      if (savedPosition != null) {
        return GpsResult(GpsStatus.cached, savedPosition);
      }
      return const GpsResult(GpsStatus.denied);
    }
  }

  try {
    final Position position = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.medium,
        timeLimit: Duration(seconds: 10),
      ),
    );
    
    // Convert Position to PositionGPS
    final PositionGPS positionGPS = PositionGPS(
      latitude: position.latitude,
      longitude: position.longitude,
      date: DateTime.now(),
    );
    
    // Save the position
    await savePosition(positionGPS);

    return GpsResult(GpsStatus.ok, positionGPS);
  } 
  catch (e) {
    return const GpsResult(GpsStatus.error);
  }
}