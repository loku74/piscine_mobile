import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:medium_weather_app/src/weather_code.dart';
import 'package:medium_weather_app/src/weather_location_data.dart';

class WeatherHourlyTabView extends StatelessWidget {
  const WeatherHourlyTabView({
    super.key,
    required this.weatherLocationData,
    this.errorText,
  });

  final WeatherLocationData weatherLocationData;
  final String? errorText;

  bool get _isLoading =>
      weatherLocationData.name == null ||
      weatherLocationData.weatherData?.hourly == null;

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
      style: const TextStyle(fontSize: 18, color: Color(0xFFe5e5e5)),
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
                  0: FlexColumnWidth(1),
                  1: FlexColumnWidth(2),
                  2: FlexColumnWidth(6.5),
                  3: FlexColumnWidth(4.5),
                  4: FlexColumnWidth(2),
                },
                children: List.generate(24, (i) {
                  final hour = weatherLocationData.weatherData!.hourly.atIndex(
                    i + DateTime.now().hour.toInt(),
                  );
                  final weather = WeatherCode.fromCode(hour.weatherCode);

                  if (i != 0 && hour.time.hour == 0) {
                    isDayAfter = true;
                  }

                  return TableRow(
                    children: [
                      Text(
                        '${hour.time.hour}',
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
                      Row(
                        spacing: 8.0,
                        mainAxisAlignment: .start,
                        children: [
                          SvgPicture.asset(
                            'assets/wind.svg',
                            width: 16,
                            height: 16,
                          ),
                          Text("${hour.windSpeed10m} km/h"),
                        ],
                      ),
                      Text(
                        '${hour.temperature2m.round()}°C',
                        textAlign: .left,
                        style: TextStyle(
                          color: getTemperatureColor(hour.temperature2m),
                          fontWeight: .bold,
                        ),
                      ),
                    ],
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
