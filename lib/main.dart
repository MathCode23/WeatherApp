import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'package:intl/date_symbol_data_local.dart';

// The main function initializes the app.
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  initializeDateFormatting('fr_FR');
  runApp(const MyApp());
}

// The MyApp widget is the root of the application. It sets up the MaterialApp and specifies the HomeScreen as the home page.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}