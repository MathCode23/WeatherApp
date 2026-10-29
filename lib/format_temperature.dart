// This function formats the temperature based on the user's preference for Celsius or Fahrenheit.
String formatTemperature(double temperature, bool useCelcius) {
  if (useCelcius) {
    return "${temperature.round()} °C";
  }
  else {
    final double fahrenheitTemperature = temperature * 9 / 5 + 32;
    return "${fahrenheitTemperature.round()} °F";
  }
}