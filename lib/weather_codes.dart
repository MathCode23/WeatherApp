import 'package:flutter/material.dart';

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

IconData getWeatherIcon(int code) {
  return switch (code) {
    0 => Icons.wb_sunny,              // Ciel dégagé
    1 => Icons.wb_sunny_outlined,     // Plutôt dégagé
    2 => Icons.cloud_queue,           // Partiellement nuageux
    3 => Icons.cloud,                 // Couvert
    45 => Icons.foggy,                // Brouillard
    48 => Icons.ac_unit,              // Brouillard givrant
    51 => Icons.grain,                // Bruine faible
    53 => Icons.grain,                // Bruine modérée
    55 => Icons.grain,                // Bruine dense
    56 => Icons.grain,                // Bruine verglaçante faible
    57 => Icons.grain,                // Bruine verglaçante dense
    61 => Icons.water_drop,           // Pluie faible
    63 => Icons.water_drop,           // Pluie modérée
    65 => Icons.water_drop,           // Pluie forte
    66 => Icons.ac_unit,              // Pluie verglaçante faible
    67 => Icons.ac_unit,              // Pluie verglaçante forte
    71 => Icons.ac_unit,              // Neige faible
    73 => Icons.ac_unit,              // Neige modérée
    75 => Icons.ac_unit,              // Neige forte
    77 => Icons.ac_unit,              // Grains de neige
    80 => Icons.umbrella,             // Averses faibles
    81 => Icons.umbrella,             // Averses modérées
    82 => Icons.umbrella,             // Averses violentes
    85 => Icons.snowing,              // Averses de neiges faibles
    86 => Icons.snowing,              // Averses de neiges fortes
    95 => Icons.thunderstorm,         // Orage
    96 => Icons.bolt,                 // Orage avec grêle faible
    97 => Icons.thunderstorm,         // Orage fort
    99 => Icons.bolt,                 // Orage avec grêle forte
    _ => Icons.help_outline,          // Inconnu
  };
}