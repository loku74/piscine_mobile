import 'package:flutter/material.dart';

class WeatherCode {
  final String description;
  final String icon;

  const WeatherCode({required this.description, required this.icon});

  static WeatherCode fromCode(int code) {
    return _codes[code] ?? const WeatherCode(description: 'Unknown', icon: '❓');
  }

  static const Map<int, WeatherCode> _codes = {
    0: WeatherCode(description: 'Clear sky', icon: '☀️'),
    1: WeatherCode(description: 'Mainly clear', icon: '🌤️'),
    2: WeatherCode(description: 'Partly cloudy', icon: '⛅'),
    3: WeatherCode(description: 'Overcast', icon: '☁️'),
    45: WeatherCode(description: 'Fog', icon: '🌫️'),
    48: WeatherCode(description: 'Icy fog', icon: '🌫️'),
    51: WeatherCode(description: 'Light drizzle', icon: '🌦️'),
    53: WeatherCode(description: 'Moderate drizzle', icon: '🌦️'),
    55: WeatherCode(description: 'Dense drizzle', icon: '🌧️'),
    56: WeatherCode(description: 'Light freezing drizzle', icon: '🌧️'),
    57: WeatherCode(description: 'Heavy freezing drizzle', icon: '🌧️'),
    61: WeatherCode(description: 'Slight rain', icon: '🌧️'),
    63: WeatherCode(description: 'Moderate rain', icon: '🌧️'),
    65: WeatherCode(description: 'Heavy rain', icon: '🌧️'),
    66: WeatherCode(description: 'Light freezing rain', icon: '🌨️'),
    67: WeatherCode(description: 'Heavy freezing rain', icon: '🌨️'),
    71: WeatherCode(description: 'Slight snowfall', icon: '🌨️'),
    73: WeatherCode(description: 'Moderate snowfall', icon: '❄️'),
    75: WeatherCode(description: 'Heavy snowfall', icon: '❄️'),
    77: WeatherCode(description: 'Snow grains', icon: '🌨️'),
    80: WeatherCode(description: 'Slight rain showers', icon: '🌦️'),
    81: WeatherCode(description: 'Moderate rain showers', icon: '🌧️'),
    82: WeatherCode(description: 'Violent rain showers', icon: '⛈️'),
    85: WeatherCode(description: 'Slight snow showers', icon: '🌨️'),
    86: WeatherCode(description: 'Heavy snow showers', icon: '🌨️'),
    95: WeatherCode(description: 'Thunderstorm', icon: '⛈️'),
    96: WeatherCode(description: 'Thunderstorm with slight hail', icon: '⛈️'),
    99: WeatherCode(description: 'Thunderstorm with heavy hail', icon: '⛈️'),
  };
}

Widget getWeatherCodeIcon(int weatherCode, [double? iconSize]) {
  return Text(
    WeatherCode.fromCode(weatherCode).icon,
    style: TextStyle(fontSize: iconSize ?? 64.0),
  );
}

Widget getWeatherCodeDescription(int weatherCode, [double? size]) {
  return Text(
    WeatherCode.fromCode(weatherCode).description,
    style: TextStyle(color: Colors.grey, fontSize: size),
  );
}

Color getTemperatureColor(double temperature) {
  if (temperature < 6.7) {
    return Colors.blue;
  } else if (temperature < 10) {
    return Colors.lightBlueAccent;
  } else if (temperature < 20) {
    return Colors.greenAccent;
  } else if (temperature < 25) {
    return Colors.green;
  } else if (temperature < 30) {
    return Colors.yellow;
  } else if (temperature < 35) {
    return Colors.orange;
  } else {
    return Colors.red;
  }
}
