import 'package:advanced_weather_app/constants/colors.dart';
import 'package:flutter/cupertino.dart';

class WeatherCode {
  final String description;
  final IconData icon;

  const WeatherCode({required this.description, required this.icon});

  static WeatherCode fromCode(int code) {
    return _codes[code] ??
        const WeatherCode(
          description: 'Unknown',
          icon: CupertinoIcons.thermometer,
        );
  }

  static const Map<int, WeatherCode> _codes = {
    0: WeatherCode(description: 'Clear sky', icon: CupertinoIcons.sun_max),
    1: WeatherCode(description: 'Mainly clear', icon: CupertinoIcons.cloud_sun),
    2: WeatherCode(
      description: 'Partly cloudy',
      icon: CupertinoIcons.cloud_sun,
    ),
    3: WeatherCode(description: 'Overcast', icon: CupertinoIcons.cloud),
    45: WeatherCode(description: 'Fog', icon: CupertinoIcons.cloud_fog),
    48: WeatherCode(description: 'Icy fog', icon: CupertinoIcons.cloud_fog),
    51: WeatherCode(
      description: 'Light drizzle',
      icon: CupertinoIcons.cloud_drizzle,
    ),
    53: WeatherCode(
      description: 'Moderate drizzle',
      icon: CupertinoIcons.cloud_drizzle,
    ),
    55: WeatherCode(
      description: 'Dense drizzle',
      icon: CupertinoIcons.cloud_drizzle,
    ),
    56: WeatherCode(
      description: 'Light freezing drizzle',
      icon: CupertinoIcons.cloud_hail,
    ),
    57: WeatherCode(
      description: 'Heavy freezing drizzle',
      icon: CupertinoIcons.cloud_hail,
    ),
    61: WeatherCode(
      description: 'Slight rain',
      icon: CupertinoIcons.cloud_drizzle,
    ),
    63: WeatherCode(
      description: 'Moderate rain',
      icon: CupertinoIcons.cloud_rain,
    ),
    65: WeatherCode(
      description: 'Heavy rain',
      icon: CupertinoIcons.cloud_heavyrain,
    ),
    66: WeatherCode(
      description: 'Light freezing rain',
      icon: CupertinoIcons.cloud_hail,
    ),
    67: WeatherCode(
      description: 'Heavy freezing rain',
      icon: CupertinoIcons.cloud_hail,
    ),
    71: WeatherCode(
      description: 'Slight snowfall',
      icon: CupertinoIcons.cloud_sleet,
    ),
    73: WeatherCode(
      description: 'Moderate snowfall',
      icon: CupertinoIcons.cloud_snow,
    ),
    75: WeatherCode(
      description: 'Heavy snowfall',
      icon: CupertinoIcons.cloud_snow,
    ),
    77: WeatherCode(
      description: 'Snow grains',
      icon: CupertinoIcons.cloud_sleet,
    ),
    80: WeatherCode(
      description: 'Slight rain showers',
      icon: CupertinoIcons.cloud_sun_rain,
    ),
    81: WeatherCode(
      description: 'Moderate rain showers',
      icon: CupertinoIcons.cloud_sun_rain,
    ),
    82: WeatherCode(
      description: 'Violent rain showers',
      icon: CupertinoIcons.cloud_heavyrain,
    ),
    85: WeatherCode(
      description: 'Slight snow showers',
      icon: CupertinoIcons.cloud_sleet,
    ),
    86: WeatherCode(
      description: 'Heavy snow showers',
      icon: CupertinoIcons.cloud_sleet,
    ),
    95: WeatherCode(
      description: 'Thunderstorm',
      icon: CupertinoIcons.cloud_bolt,
    ),
    96: WeatherCode(
      description: 'Thunderstorm with slight hail',
      icon: CupertinoIcons.cloud_bolt_rain,
    ),
    99: WeatherCode(
      description: 'Thunderstorm with heavy hail',
      icon: CupertinoIcons.cloud_bolt_rain,
    ),
  };
}

Widget getWeatherCodeIcon(int weatherCode, [double? iconSize]) {
  return Icon(
    WeatherCode.fromCode(weatherCode).icon,
    size: iconSize ?? 42,
    color: appPrimary,
  );
}

Widget getWeatherCodeDescription(int weatherCode, [double? size]) {
  return Text(
    WeatherCode.fromCode(weatherCode).description,
    style: TextStyle(color: textMuted, fontSize: size),
  );
}
