import 'package:flutter/material.dart';
import 'package:weather_app/models/place.dart';

// The LocalisationCard widget displays information about a specific location (place) in a card format.
class LocalisationCard extends StatelessWidget {
  final Place localisation;
  final Function(Place) deleteLocalisation;

  const LocalisationCard({ super.key, required this.localisation, required this.deleteLocalisation });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(localisation.name),
        subtitle: Text("${localisation.latitude}, ${localisation.longitude}"),
        trailing: IconButton(
          icon: Icon(Icons.delete),
          onPressed:() {
            deleteLocalisation(localisation);
          },
        )
      )
    );
  }
}