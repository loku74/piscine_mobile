import 'package:advanced_weather_app/constants/colors.dart';
import 'package:advanced_weather_app/src/gradient.dart';
import 'package:advanced_weather_app/src/weather_code.dart';
import 'package:advanced_weather_app/widgets/weather_container.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:advanced_weather_app/src/weather_location_data.dart';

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

  Widget hourlyWeather(int hour, int weatherCode, int temp, double windSpeed) {
    return Column(
      spacing: 8.0,
      children: [
        Text(hour.toString().padLeft(2, '0'), style: TextStyle(fontSize: 16)),
        getWeatherCodeIcon(weatherCode, 32),
        Text('$temp°', style: TextStyle(fontSize: 16)),
        Text(
          '$windSpeed km/h',
          style: TextStyle(fontSize: 12, color: Colors.white54),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (errorText != null) {
      return Center(
        child: Text(
          errorText!,
          style: const TextStyle(fontSize: 20, color: appError),
          textAlign: TextAlign.center,
        ),
      );
    }

    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    final hourNow = DateTime.now().hour;

    return DefaultTextStyle(
      style: const TextStyle(fontSize: 18, color: Color(0xFFe5e5e5)),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            spacing: 32.0,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                spacing: 4.0,
                children: [
                  Text(
                    weatherLocationData.name!,
                    style: const TextStyle(fontSize: 32),
                  ),
                  if (weatherLocationData.countryAndRegion.isNotEmpty)
                    Text(
                      weatherLocationData.countryAndRegion,
                      style: const TextStyle(fontSize: 20, color: textMuted),
                    ),
                ],
              ),
              WeatherContainer(
                child: Column(
                  crossAxisAlignment: .start,
                  spacing: 20.0,
                  children: [
                    Row(
                      spacing: 4.0,
                      children: [
                        Icon(
                          CupertinoIcons.graph_square,
                          color: Colors.white54,
                          size: 14,
                        ),
                        Text(
                          "HOURLY GRAPH FORECAST",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.white54,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 240,
                      child: Builder(
                        builder: (context) {
                          final spots = List.generate(24, (i) {
                            final hour = weatherLocationData.weatherData!.hourly
                                .atIndex(i + hourNow);
                            return FlSpot(i.toDouble(), hour.temperature2m);
                          });

                          final temps = spots.map((s) => s.y).toList();
                          final minY =
                              temps.reduce((a, b) => a < b ? a : b) - 3;
                          final maxY =
                              temps.reduce((a, b) => a > b ? a : b) + 3;

                          final avg =
                              temps.reduce((a, b) => a + b) / temps.length;

                          return LineChart(
                            LineChartData(
                              minY: minY,
                              maxY: maxY,
                              lineBarsData: [
                                LineChartBarData(
                                  spots: spots,
                                  gradient: getTemperatureGradient(minY, maxY),
                                  isCurved: true,
                                  barWidth: 4.2,
                                  dotData: FlDotData(show: false),
                                ),
                              ],

                              // axis borders (left + bottom only)
                              borderData: FlBorderData(
                                show: true,
                                border: const Border(
                                  left: BorderSide(
                                    color: Colors.white24,
                                    width: 1,
                                  ),
                                  bottom: BorderSide(
                                    color: Colors.white24,
                                    width: 1,
                                  ),
                                ),
                              ),

                              // avg
                              extraLinesData: ExtraLinesData(
                                horizontalLines: [
                                  HorizontalLine(
                                    y: avg,
                                    color: Colors.white24,
                                    strokeWidth: 1.2,
                                    dashArray: [6, 4],
                                    label: HorizontalLineLabel(
                                      show: true,
                                      alignment: Alignment.topRight,
                                      labelResolver: (line) =>
                                          ' ${line.y.round()}° avg',
                                      style: const TextStyle(
                                        color: Colors.white54,
                                        fontSize: 11,
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              titlesData: FlTitlesData(
                                rightTitles: const AxisTitles(
                                  sideTitles: SideTitles(showTitles: false),
                                ),
                                topTitles: const AxisTitles(
                                  sideTitles: SideTitles(showTitles: false),
                                ),
                                leftTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    reservedSize: 32,
                                    getTitlesWidget: (value, _) {
                                      if (value == minY || value == maxY) {
                                        return Text(
                                          '${value.round()}°',
                                          style: const TextStyle(
                                            color: Colors.white70,
                                            fontSize: 12,
                                          ),
                                        );
                                      }
                                      return const SizedBox.shrink();
                                    },
                                  ),
                                ),

                                bottomTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    reservedSize: 32,
                                    interval: 6,
                                    getTitlesWidget: (value, _) {
                                      final hour =
                                          (DateTime.now().hour +
                                              value.toInt()) %
                                          24;
                                      return Padding(
                                        padding: const EdgeInsets.only(
                                          top: 8.0,
                                        ),
                                        child: Text(
                                          hour.toString().padLeft(2, '0'),
                                          style: const TextStyle(
                                            color: Colors.white70,
                                            fontSize: 12,
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                              gridData: FlGridData(show: false),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              WeatherContainer(
                child: Column(
                  crossAxisAlignment: .start,
                  spacing: 16.0,
                  children: [
                    Row(
                      spacing: 4.0,
                      children: [
                        Icon(
                          CupertinoIcons.clock,
                          color: Colors.white54,
                          size: 14,
                        ),
                        Text(
                          "HOURLY FORECAST",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.white54,
                          ),
                        ),
                      ],
                    ),
                    SingleChildScrollView(
                      scrollDirection: .horizontal,
                      child: Row(
                        spacing: 16.0,
                        children: [
                          for (int i = 0; i < 24; i++)
                            hourlyWeather(
                              weatherLocationData
                                  .weatherData!
                                  .hourly
                                  .time[i + hourNow]
                                  .hour,
                              weatherLocationData
                                  .weatherData!
                                  .hourly
                                  .weatherCode[i + hourNow],
                              weatherLocationData
                                  .weatherData!
                                  .hourly
                                  .temperature2m[i + hourNow]
                                  .round(),
                              weatherLocationData
                                  .weatherData!
                                  .hourly
                                  .windSpeed10m[i + hourNow],
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
