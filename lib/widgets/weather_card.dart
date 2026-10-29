import 'package:flutter/material.dart';
import 'package:weather_app/weather_codes.dart';
import 'package:weather_app/format_temperature.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/models/place.dart';
import 'package:weather_app/models/forecast.dart';

// The WeatherCard widget displays the weather forecast for a specific place.
class WeatherCard extends StatefulWidget {
  final Place place;
  final Forecast forecast;
  final bool useCelsius;
  final DateFormat dateFormat = DateFormat('EEE', 'fr_FR');

  WeatherCard({ super.key, required this.place, required this.forecast, required this.useCelsius });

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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(widget.place.name, style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold)),
                  getWeatherIcon(widget.forecast.weatherCode),
                ]
              ),
              Text("${formatTemperature(widget.forecast.currentTemperature, widget.useCelsius)} · ${describeWeather(widget.forecast.weatherCode)}", style: TextStyle(fontSize: 16.0)),
              SizedBox(height: 16.0),
              Row(
                children: [for (final h in widget.forecast.todayHours) 
                  Expanded(child: Column(children: [Text("${h.hour}h", style: TextStyle(fontSize: 16.0)), Text(formatTemperature(h.temperature, widget.useCelsius), style: TextStyle(fontSize: 16.0))]))
                ]
              ),
              if (showNextDays) ...[
                Divider(),
                Row(
                  children: [for (final d in widget.forecast.nextDays) 
                    Expanded(child: Column(children: [Text(widget.dateFormat.format(d.date), style: TextStyle(fontSize: 12.0)), Text(formatTemperature(d.temperature, widget.useCelsius), style: TextStyle(fontSize: 12.0))]))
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