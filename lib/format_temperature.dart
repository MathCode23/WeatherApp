String formatTemperature(double temperature, bool useCelcius) {
  if (useCelcius) {
    return "${temperature.round()} °C";
  }
  else {
    final double fahrenheitTemperature = temperature * 9 / 5 + 32;
    return "${fahrenheitTemperature.round()} °F";
  }
}