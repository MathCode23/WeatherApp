// A class representing a GPS position. It is used to store the user’s position.
// This is a simple data class, easier and less complex than the geolocator package position class.
class PositionGPS {
  final double latitude;
  final double longitude;
  final DateTime date;

  const PositionGPS({
    required this.latitude,
    required this.longitude,
    required this.date
  });

  Map<String, dynamic> toJson() => {
    'latitude': latitude,
    'longitude': longitude,
    'date': date.toIso8601String(),
  };

  factory PositionGPS.fromJson(Map<String, dynamic> json) => PositionGPS(
    latitude: (json['latitude'] as num).toDouble(),
    longitude: (json['longitude'] as num).toDouble(),
    date: DateTime.parse(json['date'] as String),
  );
}