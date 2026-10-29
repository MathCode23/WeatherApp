import 'package:flutter/material.dart';
import 'package:weather_app/models/place.dart';
import 'package:weather_app/widgets/localisation_card.dart';

// The LocalisationList widget displays a list of localisations (places) in a column format.
class LocalisationList extends StatelessWidget {
  final List<Place> localisations;
  final Function(Place) deleteLocalisation;

  const LocalisationList({ super.key, required this.localisations, required this.deleteLocalisation  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
        localisations.length,
        (i) => LocalisationCard(localisation: localisations[i], deleteLocalisation: deleteLocalisation)
      ),
    );
  }
}