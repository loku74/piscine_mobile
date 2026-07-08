import 'package:advanced_weather_app/src/weather_data.dart';

class WeatherLocationData {
  String? name;
  String? region;
  String? country;
  double latitude = 0.0;
  double longitude = 0.0;
  WeatherData? weatherData;

  String get countryAndRegion =>
      [region, country].where((e) => e != null).join(", ");

  WeatherLocationData({this.name, this.region, this.country});
}
