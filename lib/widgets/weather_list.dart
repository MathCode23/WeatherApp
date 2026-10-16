import 'package:flutter/material.dart';
import 'package:weather_app/data/demo_data.dart';
import 'package:weather_app/widgets/weather_card.dart';
import 'package:weather_app/models/place.dart';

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
          (i) => WeatherCard(forecast: fakeForecast(), place: places[i], useCelsius: useCelsius),
        ),
    )
    );
  }
}