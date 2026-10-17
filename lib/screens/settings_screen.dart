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
  var nameController = TextEditingController();
  var latitudeController = TextEditingController();
  var longitudeController = TextEditingController();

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
      floatingActionButton: FloatingActionButton(
        onPressed:() {
          // Open a dialog, to add a new localisation
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: Text("Ajouter une ville"),
                content: Column(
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
                ),
                actions: [
                  TextButton(
                    onPressed:() {
                      Navigator.pop(context);
                    },
                    child: Text("Annuler"),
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