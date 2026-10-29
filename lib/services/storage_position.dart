import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:weather_app/models/position_gps.dart';

const _positionKey = 'position';

// Function to save the current GPS position.
Future<void> savePosition(PositionGPS position) async {
  final prefs = await SharedPreferences.getInstance();
  final raw = jsonEncode(position.toJson());
  await prefs.setString(_positionKey, raw);
}

// Function to load the last known GPS position.
Future<PositionGPS?> loadPosition() async {
  final prefs = await SharedPreferences.getInstance();
  final raw = prefs.getString(_positionKey);
  if (raw == null) {
    return null;
  }

  final data = jsonDecode(raw) as Map<String, dynamic>;
  final position = PositionGPS.fromJson(data);
  return position;
}