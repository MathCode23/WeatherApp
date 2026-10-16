import 'package:flutter/material.dart';
import 'package:weather_app/data/demo_data.dart';
import 'package:weather_app/widgets/weather_card.dart';

class WeatherList extends StatelessWidget {
  final List<PlaceForecast> placeForecasts;
  final bool useCelsius;

  const WeatherList({ super.key, required this.placeForecasts, required this.useCelsius });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: List.generate( 
          placeForecasts.length,
          (i) => WeatherCard(placeForecast: placeForecasts[i], useCelsius: useCelsius),
        ),
    )
    );
  }
}