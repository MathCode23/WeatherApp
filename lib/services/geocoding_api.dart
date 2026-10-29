import 'package:weather_app/models/place.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

// Function to search for cities using the Geocoding API.
Future<List<Place>> searchCities(String name) async {
  // Exemple URL : https://geocoding-api.open-meteo.com/v1/search?name=Saint-Etienne&count=10&
  final uri = Uri.https("geocoding-api.open-meteo.com", "/v1/search", {
    'name': name,
    'count': '10',
  });
  final response = await http.get(uri);

  if (response.statusCode != 200) {
    throw Exception('Erreur lors de la récupération des données pour $name: ${response.statusCode}');
  }

  final objectJson = jsonDecode(response.body) as Map<String, dynamic>;
  final results = objectJson['results'] as List? ?? [];
  final List<Place> places = results.map((json) {
    return Place.fromJson(json as Map<String, dynamic>);
  },).toList();

  return places;
}