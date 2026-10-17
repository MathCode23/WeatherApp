import 'package:flutter/material.dart';
import 'package:weather_app/data/demo_data.dart';
import 'package:weather_app/widgets/weather_list.dart';
import 'package:weather_app/models/place.dart';
import 'package:weather_app/screens/settings_screen.dart';

class HomeScreen extends StatefulWidget {

  const HomeScreen({ super.key });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Place> places = initialPlaces;
  bool useCelsius = true;

  void deleteLocalisation(Place localisation) {
    setState(() {
      places.remove(localisation);
    });
  }

  void addLocalisation(Place localisation) {
    setState(() {
      places.add(localisation);
    },);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text("Météo"),
          actions: [
            IconButton(
              icon: Icon(Icons.thermostat),
              onPressed:() {
                setState(() { useCelsius = !useCelsius; });
              },
            ),
            IconButton(
              icon: Icon(Icons.settings),
              onPressed:() {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SettingsScreen(localisations: places, deleteLocalisation: deleteLocalisation, addLocalisation: addLocalisation))
                );
              },
            ),
          ]
        ),
      body: WeatherList(places: places, useCelsius: useCelsius),
    );
  }
}