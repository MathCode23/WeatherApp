import 'package:flutter/material.dart';
import 'package:weather_app/weather_codes.dart';
import 'package:weather_app/format_temperature.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/models/place.dart';
import 'package:weather_app/models/forecast.dart';

class WeatherCard extends StatefulWidget {
  final Place place;
  final Forecast forecast;
  final bool useCelsius;
  final DateFormat dateFormat = DateFormat('EEE', 'fr_FR');

  WeatherCard({ super.key, required this.forecast, required this.place, required this.useCelsius });

  @override
  State<WeatherCard> createState() => _WeatherCardState();
}

class _WeatherCardState extends State<WeatherCard> {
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
              Text(widget.place.name),
              Text("${formatTemperature(widget.forecast.currentTemperature, widget.useCelsius)} · ${describeWeather(widget.forecast.weatherCode)}"),
              Row(
                children: [for (final h in widget.forecast.todayHours) 
                  Expanded(child: Column(children: [Text("${h.hour}h"), Text(formatTemperature(h.temperature, widget.useCelsius))]))
                ]
              ),
              if (showNextDays) ...[
                Divider(),
                Row(
                  children: [for (final d in widget.forecast.nextDays) 
                    Expanded(child: Column(children: [Text(widget.dateFormat.format(d.date)), Text(formatTemperature(d.temperature, widget.useCelsius))]))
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