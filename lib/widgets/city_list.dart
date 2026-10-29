import 'package:flutter/material.dart';
import 'package:weather_app/models/place.dart';
import 'package:weather_app/services/geocoding_api.dart';
import 'package:weather_app/widgets/error_card.dart';

// The CityList widget displays a list of cities based on a search query.
class CityList extends StatefulWidget {
  final String query;

  const CityList({ super.key, required this.query });

  @override
  State<CityList> createState() => _CityListState();
}

class _CityListState extends State<CityList> {
  late final Future<List<Place>> _citiesFuture;

  @override
  void initState() {
    super.initState();
    _citiesFuture = widget.query.isNotEmpty ? searchCities(widget.query) : Future.value(<Place>[]);
  }

  // Function to refresh the list of cities based on the current query.
  void _refreshCities() {
    setState(() {
      _citiesFuture = searchCities(widget.query);
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Place>>(
      future: _citiesFuture,
      builder: (context, snapshot) {
        // 1. The Future failed
        if (snapshot.hasError) {
          return ErrorCard(
            leading: Icon(Icons.wifi_off, color: Colors.red),
            title: Text('Impossible de récupérer les données pour votre recherche de ville : ${widget.query}.'),
            subtitle: Text('Vérifiez votre connexion internet et réessayez.'),
            trailing: IconButton(
              icon: Icon(Icons.refresh),
              onPressed: _refreshCities,
            ),
          );
        }
        // 2. The Future is not completed yet
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        // 3. The Future succeeded : data is no longer null
        final cities = snapshot.data!;
        // No results found
        if (cities.isEmpty) {
          return Center(
            child: Text("Aucune ville trouvée.", style: TextStyle(fontSize: 16)),
          );
        }
        // Results found
        return ListView.builder(
          itemCount: cities.length,
          itemBuilder: (context, i) {
            final city = cities[i];
            return ListTile(
              title: Text(city.name),
              subtitle: Text("Lat: ${city.latitude}, Lon: ${city.longitude}"),
              onTap: () {
                // Handle city selection
                Navigator.pop(context, city);
              },
            );
          }
        );
      }
    );
  }
}