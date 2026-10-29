import 'package:flutter/material.dart';
import 'package:weather_app/data/demo_data.dart';
import 'package:weather_app/widgets/weather_list.dart';
import 'package:weather_app/models/place.dart';
import 'package:weather_app/screens/settings_screen.dart';
import 'package:weather_app/services/storage_places.dart';
import 'package:weather_app/services/position_gps.dart';
import 'package:weather_app/widgets/position_card.dart';

class HomeScreen extends StatefulWidget {

  const HomeScreen({ super.key });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Place> places = initialPlaces;
  bool useCelsius = true;
  GpsResult? gpsResult;


  Future<void> deleteLocalisation(Place localisation) async {
    setState(() {
      places.remove(localisation);
    });
    await savePlaces(places);
  }

  Future<void> addLocalisation(Place localisation) async {
    setState(() {
      places.add(localisation);
    },);
    await savePlaces(places);
  }

  @override
  void initState() {
    super.initState();
    _loadPlaces();
    _loadGps();
  }

  Future<void> _loadPlaces() async {
    // Get places from stored SharedPreferences
    // Don't forget to use setState to update widgets with new data!
    final List<Place> loadedPlaces = await loadPlaces();

    setState(() {
      if (loadedPlaces.isNotEmpty) {
        places = loadedPlaces;
      }
      // If loadedPlaces is empty, we keep the initialPlaces as default
      // places = loadedPlaces.isEmpty ? initialPlaces : loadedPlaces;
    },);
  }

  Future<void> _loadGps() async {
    final GpsResult result = await readGps();
    setState(() {
      gpsResult = result;
    });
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
              onPressed:() async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SettingsScreen(localisations: places, deleteLocalisation: deleteLocalisation, addLocalisation: addLocalisation))
                );
              },
            ),
          ]
        ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            PositionCard(position: gpsResult?.position, useCelsius: useCelsius),
            WeatherList(places: places, useCelsius: useCelsius),
          ]
        )
      ),
    );
  }
}