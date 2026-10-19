import 'package:flutter/material.dart';
import 'package:weather_app/models/forecast.dart';
import 'package:weather_app/models/place.dart';
import 'package:weather_app/services/weather_api.dart';
import 'package:weather_app/widgets/weather_card.dart';

class ForecastCard extends StatefulWidget {
  final Place place;
  final bool useCelsius;

  const ForecastCard({ super.key, required this.place, required this.useCelsius });

  @override
  State<ForecastCard> createState() => _ForecastCardState();
}

class _ForecastCardState extends State<ForecastCard> {
  late final Future<Forecast> _forecastFuture;

  @override
  void initState() {
    super.initState();
    _forecastFuture = fetchForecast(widget.place);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Forecast>(
      future: _forecastFuture,
      builder: (context, snapshot) {
        // 1. The Future failed
        if (snapshot.hasError) {
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: ListTile(
                leading: Icon(Icons.wifi_off, color: Colors.red),
                title: Text('Impossible de récupérer les données météo pour ${widget.place.name}.'),
                subtitle: Text('Vérifiez votre connexion internet et réessayez.'),
              ),
            ),
          );
        }
        // 2. The Future is not completed yet
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        // 3. The Future succeeded : data is no longer null
        final forecast = snapshot.data!;
        return WeatherCard(
          place: widget.place,
          forecast: forecast,
          useCelsius: widget.useCelsius
        );
      },
    );
  }
}