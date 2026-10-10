import 'package:flutter/material.dart';
import 'package:weather_app/data/demo_data.dart';
import 'package:weather_app/weather_codes.dart';

class PlaceForecastCard extends StatelessWidget {
  final PlaceForecast placeForecast;

  const PlaceForecastCard({ super.key, required this.placeForecast });

  @override
  Widget build(BuildContext context) {
    return Card(
        child: ListTile(
        title: Text(placeForecast.place.name),
        subtitle: Text("${placeForecast.forecast.currentTemperature.round()} °C · ${describeWeather(placeForecast.forecast.weatherCode)}")
      ),
    );
  }
}