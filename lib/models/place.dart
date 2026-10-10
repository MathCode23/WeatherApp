class Place {
  final String name;
  final double latitude;
  final double longitude;

  const Place({
    required this.name,
    required this.latitude,
    required this.longitude
  });
}

final saintEtienne = Place(name: 'Saint-Etienne', latitude: 45.43, longitude: 4.39);