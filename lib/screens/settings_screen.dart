import 'package:flutter/material.dart';
import 'package:weather_app/models/place.dart';
import 'package:weather_app/widgets/localisation_list.dart';

class SettingsScreen extends StatefulWidget {
  final List<Place> localisations;
  final Function(Place) deleteLocalisation;
  final Function(Place) addLocalisation;

  const SettingsScreen({ super.key, required this.localisations, required this.deleteLocalisation, required this.addLocalisation });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController latitudeController = TextEditingController();
  final TextEditingController longitudeController = TextEditingController();

  void deleteLocalisation(Place localisation) {
    setState(() {
      widget.deleteLocalisation(localisation);
    },);
  }

  void addLocalisation(Place localisation) {
    setState(() {
      widget.addLocalisation(localisation);
    },);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false, // Prevents the keyboard from resizing the screen
      appBar: AppBar(
        title: Text("Localisations"),
        ),
      body: LocalisationList(localisations: widget.localisations, deleteLocalisation: deleteLocalisation),
      floatingActionButton: FloatingActionButton(
        onPressed:() {
          // Open a dialog, to add a new localisation
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: Text("Ajouter une ville"),
                content: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextField(
                        controller: nameController,
                        decoration: InputDecoration(
                          labelText: "Nom de la ville",
                        ),
                      ),
                      TextField(
                        controller: latitudeController,
                        decoration: InputDecoration(
                          labelText: "Latitude",
                        ),
                      ),
                      TextField(
                        controller: longitudeController,
                        decoration: InputDecoration(
                          labelText: "Longitude",
                        )
                      ),
                    ],
                  )
                ),
                actions: [
                  TextButton(
                    onPressed:() {
                      Navigator.pop(context);
                    },
                    child: Text("Annuler"),
                  ),
                  TextButton(
                    onPressed: () {
                      // Add the new localisation to the list
                      final String name = nameController.text;
                      final double? latitude = double.tryParse(latitudeController.text);
                      final double? longitude = double.tryParse(longitudeController.text);
                      if (name.isNotEmpty && latitude != null && longitude != null) {
                        final Place newLocalisation = Place(name: name, latitude: latitude, longitude: longitude);
                        addLocalisation(newLocalisation);
                      }
                      Navigator.pop(context);
                    },
                    child: Text("Ajouter"),
                  ),
                ],
              );
            }
          );
        },
        child: Icon(Icons.add),
      )
    );
  }
}