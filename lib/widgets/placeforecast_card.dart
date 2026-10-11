import 'package:flutter/material.dart';
import 'package:weather_app/data/demo_data.dart';
import 'package:weather_app/weather_codes.dart';

class PlaceForecastCard extends StatelessWidget {
  final PlaceForecast placeForecast;

  const PlaceForecastCard({ super.key, required this.placeForecast });

  @override
  Widget build(BuildContext context) {
    return Card(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(placeForecast.place.name),
              Text("${placeForecast.forecast.currentTemperature.round()} °C · ${describeWeather(placeForecast.forecast.weatherCode)}"),
              Row(
                children: [for (final h in placeForecast.forecast.todayHours) 
                  Expanded(child: Column(children: [Text("${h.hour}h"), Text("${h.temperature.round()}°C")]))
                ]
              ),
              Divider(),
              Row(
                children: [for (final d in placeForecast.forecast.nextDays) 
                  Expanded(child: Column(children: [Text("${d.date.day}/${d.date.month}"), Text("${d.temperature.round()}°C")]))
                ]
              ),
            ]
          ),
      ),
    );
  }
}