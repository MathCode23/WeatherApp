import 'package:flutter/material.dart';

// This functions returns a description of the weather based on the provided weather code.
String describeWeather(int code) {
  return switch (code) {
    0 => "Ciel dégagé",
    1 => "Plutôt dégagé",
    2 => "Partiellement nuageux",
    3 => "Couvert",
    45 => "Brouillard",
    48 => "Brouillard givrant",
    51 => "Bruine faible",
    53 => "Bruine modérée",
    55 => "Bruine dense",
    56 => "Bruine verglaçante faible",
    57 => "Bruine verglaçante dense",
    61 => "Pluie faible",
    63 => "Pluie modérée",
    65 => "Pluie forte",
    66 => "Pluie verglaçante faible",
    67 => "Pluie verglaçante forte",
    71 => "Neige faible",
    73 => "Neige modérée",
    75 => "Neige forte",
    77 => "Grains de neige",
    80 => "Averses faibles",
    81 => "Averses modérées",
    82 => "Averses violentes",
    85 => "Averses de neiges faibles",
    86 => "Averses de neiges fortes",
    95 => "Orage",
    96 => "Orage avec grêle faible",
    97 => "Orage fort",
    99 => "Orage avec grêle forte",
    _ => "Inconnu",
  };
}

// Size by default for weather icons.
const double size = 50.0;

// This function returns an appropriate weather icon based on the provided weather code.
Icon getWeatherIcon(int code) {
  return switch (code) {
    0 => const Icon(Icons.wb_sunny, color: Colors.amber, size: size),              // Ciel dégagé
    1 => const Icon(Icons.wb_sunny_outlined, color: Colors.amber, size: size),     // Plutôt dégagé
    2 => const Icon(Icons.cloud_queue, color: Colors.blueGrey, size: size),        // Partiellement nuageux
    3 => const Icon(Icons.cloud, color: Colors.blueGrey, size: size),              // Couvert
    45 => const Icon(Icons.foggy, color: Colors.blueGrey, size: size),             // Brouillard
    48 => const Icon(Icons.ac_unit, color: Colors.lightBlueAccent, size: size),    // Brouillard givrant
    51 => const Icon(Icons.grain, color: Colors.blue, size: size),                 // Bruine faible
    53 => const Icon(Icons.grain, color: Colors.blue, size: size),                 // Bruine modérée
    55 => const Icon(Icons.grain, color: Colors.blue, size: size),                 // Bruine dense
    56 => const Icon(Icons.grain, color: Colors.blue, size: size),                 // Bruine verglaçante faible
    57 => const Icon(Icons.grain, color: Colors.blue, size: size),                 // Bruine verglaçante dense
    61 => const Icon(Icons.water_drop, color: Colors.blue, size: size),            // Pluie faible
    63 => const Icon(Icons.water_drop, color: Colors.blue, size: size),            // Pluie modérée
    65 => const Icon(Icons.water_drop, color: Colors.blue, size: size),            // Pluie forte
    66 => const Icon(Icons.ac_unit, color: Colors.lightBlueAccent, size: size),    // Pluie verglaçante faible
    67 => const Icon(Icons.ac_unit, color: Colors.lightBlueAccent, size: size),    // Pluie verglaçante forte
    71 => const Icon(Icons.ac_unit, color: Colors.lightBlueAccent, size: size),    // Neige faible
    73 => const Icon(Icons.ac_unit, color: Colors.lightBlueAccent, size: size),    // Neige modérée
    75 => const Icon(Icons.ac_unit, color: Colors.lightBlueAccent, size: size),    // Neige forte
    77 => const Icon(Icons.ac_unit, color: Colors.lightBlueAccent, size: size),    // Grains de neige
    80 => const Icon(Icons.umbrella, color: Colors.blue, size: size),              // Averses faibles
    81 => const Icon(Icons.umbrella, color: Colors.blue, size: size),              // Averses modérées
    82 => const Icon(Icons.umbrella, color: Colors.blue, size: size),              // Averses violentes
    85 => const Icon(Icons.snowing, color: Colors.lightBlueAccent, size: size),    // Averses de neiges faibles
    86 => const Icon(Icons.snowing, color: Colors.lightBlueAccent, size: size),    // Averses de neiges fortes
    95 => const Icon(Icons.thunderstorm, color: Colors.deepPurple, size: size),    // Orage
    96 => const Icon(Icons.bolt, color: Colors.amber, size: size),                 // Orage avec grêle faible
    97 => const Icon(Icons.thunderstorm, color: Colors.deepPurple, size: size),    // Orage fort
    99 => const Icon(Icons.bolt, color: Colors.amber, size: size),                 // Orage avec grêle forte
    _ => const Icon(Icons.help_outline, color: Colors.grey, size: size),           // Inconnu
  };
}