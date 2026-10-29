import 'package:flutter/material.dart';
import 'package:weather_app/models/place.dart';
import 'package:weather_app/widgets/forecast_card.dart';

// The WeatherList widget displays a list of weather forecasts for multiple places in a scrollable column format.
class WeatherList extends StatelessWidget {
  final List<Place> places;
  final bool useCelsius;

  const WeatherList({ super.key, required this.useCelsius, required this.places });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: List.generate( 
          places.length,
          (i) => ForecastCard(key: ValueKey('${places[i].latitude}*${places[i].longitude}'), place: places[i], useCelsius: useCelsius),
        ),
      )
    );
  }
}