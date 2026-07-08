import 'package:flutter/material.dart';
import 'package:medium_weather_app/src/weather_code.dart';
import 'package:medium_weather_app/src/weather_location_data.dart';
import 'package:flutter_svg/flutter_svg.dart';

class WeatherCurrentTabView extends StatelessWidget {
  const WeatherCurrentTabView({
    super.key,
    required this.weatherLocationData,
    this.errorText,
  });

  final WeatherLocationData weatherLocationData;
  final String? errorText;

  bool get _isLoading =>
      weatherLocationData.name == null ||
      weatherLocationData.weatherData?.current == null;

  @override
  Widget build(BuildContext context) {
    if (errorText != null) {
      return Center(
        child: Text(
          errorText!,
          style: const TextStyle(fontSize: 20, color: Colors.red),
          textAlign: .center,
        ),
      );
    }

    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 64.0),
      child: Column(
        spacing: 32.0,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                weatherLocationData.name!,
                style: const TextStyle(fontSize: 32),
              ),
              if (weatherLocationData.countryAndRegion.isNotEmpty)
                Text(
                  weatherLocationData.countryAndRegion,
                  style: const TextStyle(fontSize: 20, color: Colors.grey),
                ),
            ],
          ),
          Row(
            spacing: 24.0,
            mainAxisAlignment: .center,
            children: [
              Column(
                children: [
                  getWeatherCodeIcon(
                    weatherLocationData.weatherData!.current.weatherCode,
                  ),
                  getWeatherCodeDescription(
                    weatherLocationData.weatherData!.current.weatherCode,
                  ),
                ],
              ),
              Text(
                "${weatherLocationData.weatherData!.current.temperature2m.round()} °C",
                style: TextStyle(
                  fontWeight: .bold,
                  fontSize: 42,
                  color: getTemperatureColor(
                    weatherLocationData.weatherData!.current.temperature2m,
                  ),
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 16.0,
            children: [
              SvgPicture.asset('assets/wind.svg', width: 32, height: 32),
              Text(
                "${weatherLocationData.weatherData!.current.windSpeed10m} km/h",
                style: TextStyle(fontSize: 20),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
