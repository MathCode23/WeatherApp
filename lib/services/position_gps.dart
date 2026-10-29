import 'package:geolocator/geolocator.dart';
import 'package:weather_app/models/position_gps.dart';
import 'package:weather_app/services/storage_position.dart';

// GpsStatus is an enum that represents the status of the GPS.
// ok if the GPS is working and the position is available.
// serviceDisabled if the GPS service is disabled on the device.
// denied if the user has denied the permission to access the GPS.
// deniedForever if the user has denied the permission to access the GPS and selected "Don't ask again".
// error if an error occurred while trying to access the GPS.
// cached if the GPS is not available but a last known position is available.
enum GpsStatus { ok, serviceDisabled, denied, deniedForever, error, cached }

// GpsResult is a class that represents the result of a GPS request.
class GpsResult {
  final GpsStatus status;
  final PositionGPS? position; // null unless status == ok

  const GpsResult(this.status, [this.position]);
}

// Function to search for the last known position in storage if the GPS is not available.
Future<GpsResult> searchLastPosition(GpsStatus status) async {
  final PositionGPS? savedPosition = await loadPosition();
  if (savedPosition != null) {
    return GpsResult(GpsStatus.cached, savedPosition);
  }
  return GpsResult(status);
}

// Function to read the current GPS position of the device.
Future<GpsResult> readGps() async {
  if (!await Geolocator.isLocationServiceEnabled()) {
    return searchLastPosition(GpsStatus.serviceDisabled);
  }
  
  var permission = await Geolocator.checkPermission();

  if (permission == LocationPermission.deniedForever) {
    return searchLastPosition(GpsStatus.deniedForever);
  }

  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.deniedForever) {
      return searchLastPosition(GpsStatus.deniedForever);
    }
    if (permission == LocationPermission.denied) {
      return searchLastPosition(GpsStatus.denied);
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
    return searchLastPosition(GpsStatus.error);
  }
}