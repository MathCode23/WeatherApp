import 'package:flutter/material.dart';
import 'package:weather_app/data/demo_data.dart';
import 'package:weather_app/widgets/weather_list.dart';
import 'package:weather_app/models/place.dart';

class HomeScreen extends StatefulWidget {
  final List<PlaceForecast> placeForecasts = demoData;

  HomeScreen({ super.key });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool useCelsius = true;
  List<Place> localisations = initialPlaces;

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
      body: WeatherList(placeForecasts: widget.placeForecasts, useCelsius: useCelsius),
    );
  }
}