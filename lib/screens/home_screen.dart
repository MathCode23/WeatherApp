import 'package:flutter/material.dart';
import 'package:weather_app/data/demo_data.dart';
import 'package:weather_app/widgets/placeforecast_card.dart';

class HomeScreen extends StatelessWidget {
  final PlaceForecast placeForecast = demoData[0];

  HomeScreen({ super.key });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text("Météo"),
        ),
          body: PlaceForecastCard(placeForecast: placeForecast),
      );
  }
}