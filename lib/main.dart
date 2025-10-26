import 'package:flutter/material.dart';
import 'package:weather_app/feature/Weather/Presentation/uiScreens/WeatherScreen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: Weatherscreen());
  }
}
