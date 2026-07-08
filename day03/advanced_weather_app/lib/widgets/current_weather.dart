import 'package:advanced_weather_app/constants/colors.dart';
import 'package:advanced_weather_app/widgets/weather_container.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:advanced_weather_app/src/weather_code.dart';
import 'package:advanced_weather_app/src/weather_location_data.dart';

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
          style: const TextStyle(fontSize: 20, color: appError),
          textAlign: .center,
        ),
      );
    }

    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 64.0),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: WeatherContainer(
              child: Column(
                spacing: 32.0,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        weatherLocationData.name!,
                        style: const TextStyle(fontSize: 28),
                        textAlign: .center,
                      ),
                      if (weatherLocationData.countryAndRegion.isNotEmpty)
                        Text(
                          weatherLocationData.countryAndRegion,
                          style: const TextStyle(
                            fontSize: 20,
                            color: textMuted,
                          ),
                        ),
                    ],
                  ),
                  Row(
                    spacing: 32.0,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 8.0,
                        children: [
                          getWeatherCodeIcon(
                            weatherLocationData
                                .weatherData!
                                .current
                                .weatherCode,
                          ),
                          getWeatherCodeDescription(
                            weatherLocationData
                                .weatherData!
                                .current
                                .weatherCode,
                          ),
                        ],
                      ),
                      Text(
                        "${weatherLocationData.weatherData!.current.temperature2m.round()} °C",
                        style: TextStyle(fontSize: 42),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 16.0,
                    children: [
                      Text("Wind", style: const TextStyle(color: textMuted)),
                      Text(
                        "${weatherLocationData.weatherData!.current.windSpeed10m} km/h",
                        style: const TextStyle(color: textMuted),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
