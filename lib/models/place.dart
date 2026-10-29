// A class representing a geographical place with a name and coordinates.
class Place {
  final String name;
  final double latitude;
  final double longitude;

  const Place({
    required this.name,
    required this.latitude,
    required this.longitude
  });

  Map<String, dynamic> toJson() => {
    'name': name,
    'latitude': latitude,
    'longitude': longitude,
  };

  factory Place.fromJson(Map<String, dynamic> json) => Place(
    name: json['name'] as String,
    latitude: (json['latitude'] as num).toDouble(),
    longitude: (json['longitude'] as num).toDouble(),
  );
}

// A constant representing the initial place, Saint-Etienne.
final saintEtienne = Place(name: 'Saint-Etienne', latitude: 45.43, longitude: 4.39);