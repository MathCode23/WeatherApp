import '../models/forecast.dart';
import '../models/place.dart';

// A class that combines a Place and its corresponding Forecast for demonstration data.
class PlaceForecast {
  final Place place;
  final Forecast forecast;

  const PlaceForecast(this.place, this.forecast);
}

// A list of PlaceForecast objects representing false data.
final demoData = [
  PlaceForecast(
    const Place(name: 'Saint-Etienne', latitude: 45.43, longitude: 4.39),
    Forecast(
      currentTemperature: 18.5,
      weatherCode: 61,
      todayHours: const [
        HourlyTemperature(hour: 8, temperature: 15.5),
        HourlyTemperature(hour: 12, temperature: 17.2),
        HourlyTemperature(hour: 18, temperature: 19.0),
        HourlyTemperature(hour: 20, temperature: 17.3),
      ],
      nextDays: List.generate(
        7,
        (i) => DailyMean(
          date: DateTime.now().add(Duration(days: i + 1)),
          temperature: 10.0 + i,
        )
      )
    )
  ),
  PlaceForecast(
    const Place(name: 'Paris', latitude: 48.86, longitude: 2.35),
    Forecast(
      currentTemperature: 21.0,
      weatherCode: 1,
      todayHours: const [
        HourlyTemperature(hour: 8, temperature: 18.0),
        HourlyTemperature(hour: 12, temperature: 21.0),
        HourlyTemperature(hour: 18, temperature: 23.0),
        HourlyTemperature(hour: 20, temperature: 20.0),
      ],
      nextDays: List.generate(
        7,
        (i) => DailyMean( 
          date: DateTime.now().add(Duration(days: i + 1)),
          temperature: 16.0 + i
        ),
      ),
    ),
  ), 
  PlaceForecast(
    const Place(name: 'Lyon', latitude: 45.76, longitude: 4.84),
    Forecast(
      currentTemperature: 19.0,
      weatherCode: 3,
      todayHours: const [
        HourlyTemperature(hour: 8, temperature: 16.0),
        HourlyTemperature(hour: 12, temperature: 19.0),
        HourlyTemperature(hour: 18, temperature: 21.0),
        HourlyTemperature(hour: 20, temperature: 18.0),
      ],
      nextDays: List.generate(
        7,
        (i) => DailyMean(
          date: DateTime.now().add(Duration(days: i + 1)),
          temperature: 14.0 + i
        ),
      ),
    ),
  ),
  PlaceForecast(
    const Place(name: 'Marseille', latitude: 43.3, longitude: 5.4),
    Forecast(
      currentTemperature: 25.0,
      weatherCode: 99,
      todayHours: const [
        HourlyTemperature(hour: 8, temperature: 22.0),
        HourlyTemperature(hour: 12, temperature: 25.0),
        HourlyTemperature(hour: 18, temperature: 27.0),
        HourlyTemperature(hour: 20, temperature: 24.0),
      ],
      nextDays: List.generate(
        7,
        (i) => DailyMean(
          date: DateTime.now().add(Duration(days: i + 1)),
          temperature: 20.0 + i
        ),
      ),
    ),
  ),
  PlaceForecast(
    const Place(
      name: 'Toulouse',
      latitude: 43.6047,
      longitude: 1.4442,
    ),
    Forecast(
      currentTemperature: 27.0,
      weatherCode: 0,
      todayHours: const [
        HourlyTemperature(hour: 8, temperature: 21.0),
        HourlyTemperature(hour: 12, temperature: 27.0),
        HourlyTemperature(hour: 18, temperature: 29.0),
        HourlyTemperature(hour: 20, temperature: 25.0),
      ],
      nextDays: List.generate(
        7,
        (i) => DailyMean(
          date: DateTime.now().add(Duration(days: i + 1)),
          temperature: 22.0 + i,
        ),
      ),
    ),
  ),
];

// A function that generates a fake Forecast object.
Forecast fakeForecast() {
  return Forecast(
    currentTemperature: 18.5,
    weatherCode: 61,
    todayHours: const [
      HourlyTemperature(hour: 8, temperature: 15.5),
      HourlyTemperature(hour: 12, temperature: 17.2),
      HourlyTemperature(hour: 18, temperature: 19.0),
      HourlyTemperature(hour: 20, temperature: 17.3),
    ],
    nextDays: List.generate(
      7,
      (i) => DailyMean(
        date: DateTime.now().add(Duration(days: i + 1)),
        temperature: 10.0 + i,
      )
    )
  );
}

// A list of initial places to be used in the app.
List<Place> initialPlaces = [
  const Place(name: 'Saint-Etienne', latitude: 45.43, longitude: 4.39),
  const Place(name: 'Paris', latitude: 48.86, longitude: 2.35),
  const Place(name: 'Lyon', latitude: 45.76, longitude: 4.84),
];