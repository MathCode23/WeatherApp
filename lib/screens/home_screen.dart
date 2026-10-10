import 'package:flutter/material.dart';
import 'package:weather_app/data/demo_data.dart';
import 'package:weather_app/widgets/placeforecast_card.dart';

class HomeScreen extends StatelessWidget {
  final List<PlaceForecast> placeForecasts = demoData;

  HomeScreen({ super.key });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text("Météo"),
        ),
          body: Column(
            children: List.generate( 
              placeForecasts.length,
              (i) => PlaceForecastCard(placeForecast: placeForecasts[i]),
            ),
          ),
      );
  }
}