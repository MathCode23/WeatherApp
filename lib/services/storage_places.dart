import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:weather_app/models/place.dart';

const _placesKey = 'places';

// Function to save a list of places.
Future<void> savePlaces(List<Place> places) async {
  final prefs = await SharedPreferences.getInstance(); // To ask the access to the store zone of the phone
  final raw = jsonEncode(places.map((p) => p.toJson()).toList()); // Store the list of places as a list of JSON objects
  await prefs.setString(_placesKey, raw); // The phone store the string in the key _placesKey in memory
}

// Function to load a list of places.
Future<List<Place>> loadPlaces() async {
  // Read the string, return [] if it is null.
  final prefs = await SharedPreferences.getInstance();
  final raw = prefs.getString(_placesKey);
  if (raw == null) {
    return [];  
  }

  // otherwise jsonDecode it and convert each element with Place.fromJson
  final data = jsonDecode(raw) as List;
  final places = data.map((json) => Place.fromJson(json as Map<String, dynamic>)).toList();

  return places;
}