import 'package:weather_app/models/forecast.dart';
import 'package:weather_app/models/place.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

// Function to fetch the weather forecast for a given place using the Open-Meteo API.
Future<Forecast> fetchForecast(Place place) async {
  // Exemple URL : https://api.open-meteo.com/v1/forecast?latitude=52.52&longitude=13.41&daily=temperature_2m_mean&hourly=temperature_2m&current=temperature_2m,weather_code 
  final uri = Uri.https('api.open-meteo.com', '/v1/forecast', {
    'latitude': '${place.latitude}',
    'longitude': '${place.longitude}',
    'daily': 'temperature_2m_mean',
    'hourly': 'temperature_2m',
    'current': 'temperature_2m,weather_code',
  });
  final response = await http.get(uri);

  if (response.statusCode != 200) {
    throw Exception('Erreur lors de la récupération des données pour ${place.name}: ${response.statusCode}');
  }

  final objectJson = jsonDecode(response.body) as Map<String, dynamic>;
  final Forecast forecast = Forecast.fromJson(objectJson);

  return forecast;
}