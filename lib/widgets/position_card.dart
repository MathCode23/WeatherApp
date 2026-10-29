import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:weather_app/services/position_gps.dart';
import 'package:weather_app/models/place.dart';
import 'package:weather_app/widgets/forecast_card.dart';
import 'package:weather_app/models/position_gps.dart';
import 'package:weather_app/widgets/error_card.dart';

// The PositionCard widget displays the user's current GPS position and its corresponding weather forecast.
// It handles various GPS statuses and provides appropriate feedback to the user, including error messages and refresh options.
class PositionCard extends StatefulWidget {
  final bool useCelsius;

  const PositionCard({ super.key, required this.useCelsius });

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

  // Function to refresh the GPS position by re-reading it and updating the state.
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
        // 1. The Future is not completed yet (also true during a refresh)
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        // 2. The Future failed
        if (snapshot.hasError) {
          return ErrorCard(
            leading: Icon(Icons.wifi_off, color: Colors.red),
            title: Text('Impossible de récupérer votre position GPS.'),
            subtitle: Text('Une erreur est survenue lors de la lecture de votre position.'),
            trailing: IconButton(
              icon: Icon(Icons.refresh),
              onPressed: _refreshGps,
            ),
          );
        }
        // 3. The Future is not completed yet
        if (!snapshot.hasData) {
          return Center(child: CircularProgressIndicator());
        }
        // 4. The Future succeeded : data is no longer null
        final gpsResult = snapshot.data!;
        switch (gpsResult.status) {
          case GpsStatus.ok:
            final PositionGPS currentPosition = gpsResult.position!;
            final Place currentPlace = Place(name: 'Ma position', latitude: currentPosition.latitude, longitude: currentPosition.longitude);
            return ForecastCard(place: currentPlace, useCelsius: widget.useCelsius);

          case GpsStatus.cached:
            final PositionGPS cachedPosition = gpsResult.position!;
            final date = cachedPosition.date;
            final hour = date.hour.toString().padLeft(2, '0');
            final minute = date.minute.toString().padLeft(2, '0');
            final time = '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year} à $hour:$minute';
            final Place cachedPlace = Place(name: 'Dernière position connue le $time (GPS indisponible).', latitude: cachedPosition.latitude, longitude: cachedPosition.longitude);
            return ForecastCard(place: cachedPlace, useCelsius: widget.useCelsius);

          case GpsStatus.serviceDisabled:
            return ErrorCard(
              leading: Icon(Icons.gps_off, color: Colors.red),
              title: Text('GPS désactivé : aucune position enregistrée.'),
              subtitle: Text('Veuillez activer le service de localisation dans les paramètres de votre appareil.'),
              trailing: IconButton(
                icon: Icon(Icons.settings),
                onPressed: () async {
                  await Geolocator.openLocationSettings();
                }
              ) 
            );

          case GpsStatus.denied:
            return ErrorCard(
              leading: Icon(Icons.gps_off, color: Colors.red),
              title: Text('GPS indisponible : permission refusée.'),
              subtitle: Text('Veuillez autoriser l\'accès à la localisation dans les paramètres de votre appareil.'),
              trailing: IconButton(
                icon: Icon(Icons.refresh),
                onPressed: _refreshGps,
              ),
            );

          case GpsStatus.deniedForever:
            return ErrorCard(
              leading: Icon(Icons.gps_off, color: Colors.red),
              title: Text('GPS indisponible : permission refusée définitivement.'),
              subtitle: Text('Veuillez autoriser l\'accès à la localisation dans les paramètres de votre appareil.'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.settings),
                    onPressed: () async {
                      await Geolocator.openAppSettings();
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.refresh),
                    onPressed: _refreshGps,
                  ),
                ],
              ),
            );

          case GpsStatus.error:
            return ErrorCard(
              leading: Icon(Icons.error, color: Colors.red),
              title: Text('GPS indisponible : erreur inconnue.'),
              subtitle: Text('Une erreur est survenue lors de la récupération de votre position GPS.'),
              trailing: IconButton(
                icon: Icon(Icons.refresh),
                onPressed: _refreshGps,
              ),
            );
        }
      },
    );
  }
}