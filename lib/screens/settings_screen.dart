import 'package:flutter/material.dart';
import 'package:weather_app/models/place.dart';
import 'package:weather_app/widgets/localisation_list.dart';
import 'package:weather_app/screens/search_screen.dart';

// The SettingsScreen widget allows users to manage their saved locations.
// Users can view the list of saved locations, delete existing ones, and add new locations.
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
        onPressed:() async {
          final messenger = ScaffoldMessenger.of(context);

          final Place? selectedCity = await Navigator.push<Place>(
            context,
            MaterialPageRoute(builder: ((context) => SearchScreen())
          ));

          if (selectedCity != null) {
            if (widget.localisations.any((place) => place.name == selectedCity.name)) {
              // Show a snackbar if the city is already in the list
              messenger.showSnackBar(
                SnackBar(content: Text("${selectedCity.name} est déjà dans la liste."))
              );
            } 
            else {
              addLocalisation(selectedCity);
            }
          }
        },
        child: Icon(Icons.add),
      )
    );
  }
}