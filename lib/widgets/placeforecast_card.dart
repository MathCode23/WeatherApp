import 'package:flutter/material.dart';
import 'package:weather_app/data/demo_data.dart';
import 'package:weather_app/weather_codes.dart';

class PlaceForecastCard extends StatefulWidget {
  final PlaceForecast placeForecast;

  const PlaceForecastCard({ super.key, required this.placeForecast });

  @override
  State<PlaceForecastCard> createState() => _PlaceForecastCardState();
}

class _PlaceForecastCardState extends State<PlaceForecastCard> {
  bool showNextDays = false;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        setState(() { showNextDays = !showNextDays; });
      },
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.placeForecast.place.name),
              Text("${widget.placeForecast.forecast.currentTemperature.round()} °C · ${describeWeather(widget.placeForecast.forecast.weatherCode)}"),
              Row(
                children: [for (final h in widget.placeForecast.forecast.todayHours) 
                  Expanded(child: Column(children: [Text("${h.hour}h"), Text("${h.temperature.round()}°C")]))
                ]
              ),
              if (showNextDays) ...[
                Divider(),
                Row(
                  children: [for (final d in widget.placeForecast.forecast.nextDays) 
                    Expanded(child: Column(children: [Text("${d.date.day}/${d.date.month}"), Text("${d.temperature.round()}°C")]))
                  ]
                ),
              ]
            ]
          ),
      ),
    ),
    );
  }
}