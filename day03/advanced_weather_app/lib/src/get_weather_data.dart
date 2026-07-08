import 'dart:convert';
import 'package:http/http.dart';
import 'package:advanced_weather_app/src/weather_data.dart';

Future<WeatherData> getWeatherData(double latitude, double longitude) async {
  const String timezone = 'Europe/London';

  final uri = Uri.https('api.open-meteo.com', '/v1/forecast', {
    'latitude': latitude.toString(),
    'longitude': longitude.toString(),
    'daily':
        'weather_code,temperature_2m_min,temperature_2m_max,wind_speed_10m_max,temperature_2m_mean',
    'hourly': 'temperature_2m,weather_code,wind_speed_10m',
    'current': 'temperature_2m,weather_code,wind_speed_10m',
    'timezone': timezone,
  });

  final httpResponse = await get(uri);

  if (httpResponse.statusCode != 200) {
    throw Exception('Failed to fetch weather data: ${httpResponse.statusCode}');
  }

  final Map<String, dynamic> data = jsonDecode(httpResponse.body);

  return WeatherData(
    current: CurrentWeather.fromJson(data['current'] as Map<String, dynamic>),
    hourly: HourlyWeather.fromJson(data['hourly'] as Map<String, dynamic>),
    daily: DailyWeather.fromJson(data['daily'] as Map<String, dynamic>),
  );
}
