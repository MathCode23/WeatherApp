import 'package:flutter/material.dart';
import 'package:weather_app/data/demo_data.dart';
import 'package:weather_app/weather_codes.dart';
import 'package:weather_app/format_temperature.dart';
import 'package:intl/intl.dart';

class PlaceForecastCard extends StatefulWidget {
  final PlaceForecast placeForecast;
  final bool useCelsius;
  final DateFormat dateFormat = DateFormat('EEE', 'fr_FR');

  PlaceForecastCard({ super.key, required this.placeForecast, required this.useCelsius });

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
              Text("${formatTemperature(widget.placeForecast.forecast.currentTemperature, widget.useCelsius)} · ${describeWeather(widget.placeForecast.forecast.weatherCode)}"),
              Row(
                children: [for (final h in widget.placeForecast.forecast.todayHours) 
                  Expanded(child: Column(children: [Text("${h.hour}h"), Text(formatTemperature(h.temperature, widget.useCelsius))]))
                ]
              ),
              if (showNextDays) ...[
                Divider(),
                Row(
                  children: [for (final d in widget.placeForecast.forecast.nextDays) 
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