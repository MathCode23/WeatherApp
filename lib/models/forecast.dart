// A class representing the hourly temperature data.
class HourlyTemperature {
  final int hour;
  final double temperature;

  const HourlyTemperature({
    required this.hour,
    required this.temperature
  });
}

// A class representing the daily mean temperature data.
class DailyMean {
  final DateTime date;
  final double temperature;

  const DailyMean({
    required this.date,
    required this.temperature
  });
}

// A class representing the weather forecast for a specific place.
class Forecast {
  final double currentTemperature;
  final int weatherCode;
  final List<HourlyTemperature> todayHours;
  final List<DailyMean> nextDays;

  const Forecast({
    required this.currentTemperature,
    required this.weatherCode,
    required this.todayHours,
    required this.nextDays
  });

  factory Forecast.fromJson(Map<String, dynamic> json) {
    // Extract the main structure of the JSON object
    final current = json['current'] as Map<String, dynamic>;
    final hourly = json['hourly'] as Map<String, dynamic>;
    final daily = json['daily'] as Map<String, dynamic>;

    // Extract current temperature and weather code
    final double currentTemperature = (current['temperature_2m'] as num).toDouble();
    final int weatherCode = current['weather_code'] as int;

    // Extract hourly temperature for today (8 AM, 12 PM, 4 PM, 8 PM)
    final List<HourlyTemperature> todayHours = [];
    final List<int> hoursToExtract = [8, 12, 16, 20];
    
    final hourlyTimes = hourly['time'] as List<dynamic>;
    final hourlyTemperatures = hourly['temperature_2m'] as List<dynamic>;
    
    for (int i = 0; i < hourlyTimes.length; i++) {
      final DateTime date = DateTime.parse(hourlyTimes[i] as String);
      if (date.day == DateTime.now().day && hoursToExtract.contains(date.hour)) {
        todayHours.add(
          HourlyTemperature(hour: (date.hour as num).toInt(), temperature: (hourlyTemperatures[i] as num).toDouble())
        );
      }
    }

    // Extract daily mean temperature for the next 7 days
    final List<DailyMean> nextDays = [];
    
    final dailyTimes = daily['time'] as List<dynamic>;
    final dailyTemperatures = daily['temperature_2m_mean'] as List<dynamic>;

    for (int i = 1; i < dailyTimes.length; i++) {
      final DateTime date = DateTime.parse(dailyTimes[i] as String);
      final DailyMean dailyMean = DailyMean(date: date, temperature: (dailyTemperatures[i] as num).toDouble());
      nextDays.add(dailyMean);
    }

    // Create and return the Forecast object
    final Forecast forecast = Forecast(
      currentTemperature: currentTemperature,
      weatherCode: weatherCode,
      todayHours: todayHours,
      nextDays: nextDays
    );

    return forecast;
  }
}