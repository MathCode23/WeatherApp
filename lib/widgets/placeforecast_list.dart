import 'package:flutter/material.dart';
import 'package:weather_app/data/demo_data.dart';
import 'package:weather_app/widgets/placeforecast_card.dart';

class PlaceForecastList extends StatelessWidget {
  final List<PlaceForecast> placeForecasts;
  final bool useCelsius;

  const PlaceForecastList({ super.key, required this.placeForecasts, required this.useCelsius });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: List.generate( 
          placeForecasts.length,
          (i) => PlaceForecastCard(placeForecast: placeForecasts[i], useCelsius: useCelsius),
        ),
    )
    );
  }
}