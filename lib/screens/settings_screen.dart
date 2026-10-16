import 'package:flutter/material.dart';
import 'package:weather_app/models/place.dart';
import 'package:weather_app/widgets/localisation_list.dart';

class SettingsScreen extends StatelessWidget {
  final List<Place> localisations = [
    Place(name: "Saint-Etienne", latitude: 42.34, longitude: 3.44),
    Place(name: "Paris", latitude: 48.85, longitude: 2.35),
    Place(name: "Marseille", latitude: 43.29, longitude: 5.37),
  ];

  SettingsScreen({ super.key });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Localisations"),
        ),
      body: LocalisationList(localisations: localisations),
    );
  }
}