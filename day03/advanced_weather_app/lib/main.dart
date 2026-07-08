import 'package:advanced_weather_app/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:advanced_weather_app/screens/weather.dart';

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
        colorScheme: ColorScheme.dark(primary: appPrimary),
        splashColor: Colors.transparent,
        splashFactory: NoSplash.splashFactory,
        tabBarTheme: TabBarThemeData(
          overlayColor: WidgetStatePropertyAll(Colors.transparent),
        ),
      ),
    );
  }
}
