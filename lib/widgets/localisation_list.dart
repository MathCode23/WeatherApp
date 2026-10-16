import 'package:flutter/material.dart';
import 'package:weather_app/models/place.dart';

class LocalisationList extends StatelessWidget {
  final List<Place> localisations;

  const LocalisationList({ super.key, required this.localisations });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
        localisations.length,
        (i) => ListTile(
          title: Text(localisations[i].name),
          subtitle: Text("${localisations[i].latitude}, ${localisations[i].longitude}")
          )
      ),
    );
  }
}