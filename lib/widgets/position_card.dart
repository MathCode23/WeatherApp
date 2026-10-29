import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:weather_app/services/position_gps.dart';
import 'package:weather_app/models/place.dart';
import 'package:weather_app/widgets/forecast_card.dart';
import 'package:weather_app/models/position_gps.dart';

class PositionCard extends StatefulWidget {
  final PositionGPS? position;
  final bool useCelsius;

  const PositionCard({ super.key, required this.position, required this.useCelsius });

  @override
  State<PositionCard> createState() => _PositionCardState();
}

class _PositionCardState extends State<PositionCard> {
  late Future<GpsResult> _gpsFuture;

  @override
  void initState() {
    super.initState();
    _gpsFuture = readGps();
  }

  void _refreshGps() {
    setState(() {
      _gpsFuture = readGps();
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<GpsResult>(
      future: _gpsFuture,
      builder: (context, snapshot) {
        // 1. The Future failed
        if (snapshot.hasError) {
          return Card(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: ListTile(
                leading: Icon(Icons.wifi_off, color: Colors.red),
                title: Text('Impossible de récupérer votre position GPS.'),
                subtitle: Text('Une erreur est survenue lors de la lecture de votre position.'),
                trailing: IconButton(
                  icon: Icon(Icons.refresh),
                  onPressed: _refreshGps,
                ),
              ),
            ),
          );
        }
        // 2. The Future is not completed yet
        if (!snapshot.hasData) {
          return Center(child: CircularProgressIndicator());
        }
        // 3. The Future succeeded : data is no longer null
        final gpsResult = snapshot.data!;
        switch (gpsResult.status) {
          case GpsStatus.ok:
            final PositionGPS currentPosition = gpsResult.position!;
            final Place currentPlace = Place(name: 'Ma position', latitude: currentPosition.latitude, longitude: currentPosition.longitude);
            return ForecastCard(place: currentPlace, useCelsius: widget.useCelsius);
          case GpsStatus.serviceDisabled:
            return Card(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: ListTile(
                  leading: Icon(Icons.gps_off, color: Colors.red),
                  title: Text('GPS désactivé : aucune position enregistrée.'),
                  subtitle: Text('Veuillez activer le service de localisation dans les paramètres de votre appareil.'),
                  trailing: IconButton(
                    icon: Icon(Icons.settings),
                    onPressed: () async {
                      await Geolocator.openLocationSettings();
                    }
                  ),
                ),
              ),
            );
          case GpsStatus.denied:
            return Card(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: ListTile(
                  leading: Icon(Icons.gps_off, color: Colors.red),
                  title: Text('GPS indisponible : permission refusée.'),
                  subtitle: Text('Veuillez autoriser l\'accès à la localisation dans les paramètres de votre appareil.'),
                  trailing: IconButton(
                    icon: Icon(Icons.maps_ugc),
                    onPressed: _refreshGps,
                  ),
                ),
              ),
            );
          case GpsStatus.deniedForever:
            return Card(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: ListTile(
                  leading: Icon(Icons.gps_off, color: Colors.red),
                  title: Text('GPS indisponible : permission refusée définitivement.'),
                  subtitle: Text('Veuillez autoriser l\'accès à la localisation dans les paramètres de votre appareil.'),
                  trailing: IconButton(
                    icon: Icon(Icons.settings),
                    onPressed: () async {
                      await Geolocator.openAppSettings();
                    }
                  ),
                ),
              ),
            );
          case GpsStatus.error:
            return Card(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: ListTile(
                  leading: Icon(Icons.error, color: Colors.red),
                  title: Text('GPS indisponible : erreur inconnue.'),
                  subtitle: Text('Une erreur est survenue lors de la récupération de votre position GPS.'),
                  trailing: IconButton(
                    icon: Icon(Icons.refresh),
                    onPressed: _refreshGps,
                  ),
                ),
              ),
            );
          case GpsStatus.cached:
            final PositionGPS cachedPosition = gpsResult.position!;
            final date = cachedPosition.date;
            final hour = date.hour.toString().padLeft(2, '0');
            final minute = date.minute.toString().padLeft(2, '0');
            final time = '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year} à $hour:$minute';
            final Place cachedPlace = Place(name: 'Dernière position connue le $time (GPS indisponible)', latitude: cachedPosition.latitude, longitude: cachedPosition.longitude);
            return ForecastCard(place: cachedPlace, useCelsius: widget.useCelsius);
        }
      },
    );
  }
}