import 'package:flutter/material.dart';
import 'package:weather_app/models/place.dart';

class LocalisationCard extends StatelessWidget {
  final Place localisation;

  const LocalisationCard({ super.key, required this.localisation});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(localisation.name),
        subtitle: Text("${localisation.latitude}, ${localisation.longitude}")
      )
    );
  }
}