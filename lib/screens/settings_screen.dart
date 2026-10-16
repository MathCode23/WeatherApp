import 'package:flutter/material.dart';
import 'package:weather_app/models/place.dart';
import 'package:weather_app/widgets/localisation_list.dart';

class SettingsScreen extends StatefulWidget {
  final List<Place> localisations;
  final Function(Place) deleteLocalisation;

  const SettingsScreen({ super.key, required this.localisations, required this.deleteLocalisation });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {

  void deleteLocalisation(Place localisation) {
    setState(() {
      widget.deleteLocalisation(localisation);
    },);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Localisations"),
        ),
      body: LocalisationList(localisations: widget.localisations, deleteLocalisation: deleteLocalisation),
    );
  }
}