import 'package:flutter/material.dart';
import 'package:weather_app/data/demo_data.dart';
import 'package:weather_app/widgets/placeforecast_list.dart';

class HomeScreen extends StatefulWidget {
  final List<PlaceForecast> placeForecasts = demoData;

  HomeScreen({ super.key });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool useCelsius = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text("Météo"),
          actions: [
            IconButton(
              icon: Icon(Icons.settings),
              onPressed:() {
                setState(() { useCelsius = !useCelsius; });
              },
            ),
          ]
        ),
      body: PlaceForecastList(placeForecasts: widget.placeForecasts, useCelsius: useCelsius),
    );
  }
}