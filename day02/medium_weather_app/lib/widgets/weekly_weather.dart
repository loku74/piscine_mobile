import 'package:flutter/material.dart';
import 'package:medium_weather_app/src/weather_code.dart';
import 'package:medium_weather_app/src/weather_location_data.dart';

class WeatherWeeklyTabView extends StatelessWidget {
  const WeatherWeeklyTabView({
    super.key,
    required this.weatherLocationData,
    this.errorText,
  });

  final WeatherLocationData weatherLocationData;
  final String? errorText;

  bool get _isLoading =>
      weatherLocationData.name == null ||
      weatherLocationData.weatherData?.daily == null;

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

    bool isDayAfter = false;
    return DefaultTextStyle(
      style: const TextStyle(fontSize: 20, color: Color(0xFFe5e5e5)),
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(vertical: 16.0),
          child: Column(
            spacing: 32.0,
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
              Table(
                defaultVerticalAlignment: .middle,
                columnWidths: const {
                  0: FlexColumnWidth(2),
                  1: FlexColumnWidth(2),
                  2: FlexColumnWidth(6),
                  3: FlexColumnWidth(2),
                  4: FlexColumnWidth(2),
                },
                children: List.generate(
                  weatherLocationData.weatherData!.daily.length,
                  (i) {
                    final day = weatherLocationData.weatherData!.daily.atIndex(
                      i,
                    );
                    final weather = WeatherCode.fromCode(day.weatherCode);

                    if (i != 0 && day.time.hour == 0) {
                      isDayAfter = true;
                    }

                    return TableRow(
                      children: [
                        Text(
                          "${day.time.month}/${day.time.day}",
                          textAlign: .right,
                          style: TextStyle(
                            color: isDayAfter ? Colors.grey : null,
                          ),
                        ),
                        Text(weather.icon, textAlign: .right),
                        Text(
                          "  ${weather.description}",
                          textAlign: .left,
                          style: TextStyle(
                            color: isDayAfter ? Colors.grey : null,
                          ),
                        ),
                        Text(
                          '${day.temperature2mMin.round()}°C',
                          textAlign: .left,
                          style: TextStyle(
                            color: getTemperatureColor(day.temperature2mMin),
                            fontWeight: .bold,
                          ),
                        ),
                        Text(
                          '${day.temperature2mMax.round()}°C',
                          textAlign: .left,
                          style: TextStyle(
                            color: getTemperatureColor(day.temperature2mMax),
                            fontWeight: .bold,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
