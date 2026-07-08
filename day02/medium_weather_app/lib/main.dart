import 'package:flutter/material.dart';
import 'package:medium_weather_app/screens/weather.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather App',
      home: const WeatherScreen(),
      theme: ThemeData(
        colorScheme: ColorScheme.dark(
          surface: Color(0x42424242),
          primary: Colors.lightBlueAccent,
        ),
        splashColor: Colors.transparent,
        splashFactory: NoSplash.splashFactory,
      ),
    );
  }
}
