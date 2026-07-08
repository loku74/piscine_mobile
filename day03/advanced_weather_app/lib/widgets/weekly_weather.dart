import 'package:advanced_weather_app/constants/colors.dart';
import 'package:advanced_weather_app/src/gradient.dart';
import 'package:advanced_weather_app/src/weather_code.dart';
import 'package:advanced_weather_app/widgets/weather_container.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:advanced_weather_app/src/weather_location_data.dart';

class _TableCell extends StatelessWidget {
  const _TableCell({
    required this.child,
    this.alignment = Alignment.centerLeft,
  });

  final Widget child;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 0, vertical: 12),
      child: Align(alignment: alignment, child: child),
    );
  }
}

class WeatherWeeklyTabView extends StatelessWidget {
  WeatherWeeklyTabView({
    super.key,
    required this.weatherLocationData,
    this.errorText,
  });

  final WeatherLocationData weatherLocationData;
  final String? errorText;
  final graphVerticalPadding = 3;
  final weekDays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  bool get _isLoading =>
      weatherLocationData.name == null ||
      weatherLocationData.weatherData?.daily == null;

  Widget weeklyWeather(int hour, int weatherCode, int temp, double windSpeed) {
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

    return DefaultTextStyle(
      style: const TextStyle(fontSize: 18, color: Color(0xFFe5e5e5)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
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
                          "WEEKLY GRAPH FORECAST",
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
                          final spotMax = List.generate(
                            weatherLocationData.weatherData!.daily.length,
                            (i) {
                              final day = weatherLocationData.weatherData!.daily
                                  .atIndex(i);
                              return FlSpot(i.toDouble(), day.temperature2mMax);
                            },
                          );

                          final spotMin = List.generate(
                            weatherLocationData.weatherData!.daily.length,
                            (i) {
                              final day = weatherLocationData.weatherData!.daily
                                  .atIndex(i);
                              return FlSpot(i.toDouble(), day.temperature2mMin);
                            },
                          );

                          final tempsMax = spotMax.map((s) => s.y).toList();
                          final tempsMin = spotMin.map((s) => s.y).toList();

                          final tempMaxMin = tempsMax.reduce(
                            (a, b) => a < b ? a : b,
                          );
                          final tempMaxMax = tempsMax.reduce(
                            (a, b) => a > b ? a : b,
                          );

                          final tempMinMin = tempsMin.reduce(
                            (a, b) => a < b ? a : b,
                          );
                          final tempMinMax = tempsMin.reduce(
                            (a, b) => a > b ? a : b,
                          );

                          final avg =
                              (tempsMax + tempsMin).reduce((a, b) => a + b) /
                              (tempsMax.length + tempsMin.length);

                          return LineChart(
                            LineChartData(
                              minY: tempMinMin - graphVerticalPadding,
                              maxY: tempMaxMax + graphVerticalPadding,
                              lineBarsData: [
                                LineChartBarData(
                                  spots: spotMin,
                                  gradient: getTemperatureGradient(
                                    tempMinMin,
                                    tempMinMax,
                                  ),
                                  isCurved: true,
                                  barWidth: 4.2,
                                  dotData: FlDotData(show: false),
                                ),

                                LineChartBarData(
                                  spots: spotMax,
                                  gradient: getTemperatureGradient(
                                    tempMaxMin,
                                    tempMaxMax,
                                  ),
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
                                    interval: 12,
                                    getTitlesWidget: (value, _) {
                                      return Text(
                                        '${value.round()}°',
                                        style: const TextStyle(
                                          color: Colors.white70,
                                          fontSize: 12,
                                        ),
                                      );
                                    },
                                  ),
                                ),

                                bottomTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    reservedSize: 32,
                                    interval: 1,
                                    getTitlesWidget: (value, test) {
                                      return Padding(
                                        padding: const EdgeInsets.only(
                                          top: 8.0,
                                        ),
                                        child: Text(
                                          "${weatherLocationData.weatherData!.daily.atIndex(value.toInt()).time.day.toString()}/${weatherLocationData.weatherData!.daily.atIndex(value.toInt()).time.month.toString()}",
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
                  spacing: 12,
                  children: [
                    Row(
                      spacing: 4.0,
                      children: [
                        Icon(
                          CupertinoIcons.calendar,
                          color: Colors.white54,
                          size: 14,
                        ),
                        Text(
                          "WEEKLY FORECAST",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.white54,
                          ),
                        ),
                      ],
                    ),
                    Table(
                      defaultVerticalAlignment: .middle,
                      columnWidths: const {
                        0: FlexColumnWidth(1), // date dd.mm
                        1: FlexColumnWidth(1), // weekday
                        2: FixedColumnWidth(32), // icon
                        3: FlexColumnWidth(1), // min temp
                        4: FlexColumnWidth(1), // max temp
                        5: FlexColumnWidth(1), // mean temp
                        6: FlexColumnWidth(1), // wind speed
                      },
                      children: [
                        for (
                          int i = 0;
                          i < weatherLocationData.weatherData!.daily.length;
                          i++
                        )
                          TableRow(
                            decoration:
                                i ==
                                    weatherLocationData
                                            .weatherData!
                                            .daily
                                            .length -
                                        1
                                ? null
                                : const BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(
                                        color: Colors.white12,
                                        width: 1,
                                      ),
                                    ),
                                  ),
                            children: [
                              // date
                              _TableCell(
                                child: Text(
                                  "${weatherLocationData.weatherData!.daily.time[i].day}/${weatherLocationData.weatherData!.daily.time[i].month}",
                                  style: const TextStyle(
                                    fontSize: 20,
                                    color: Colors.white54,
                                  ),
                                ),
                              ),

                              // weekday
                              _TableCell(
                                child: Text(
                                  weekDays[weatherLocationData
                                          .weatherData!
                                          .daily
                                          .time[i]
                                          .weekday -
                                      1],
                                  style: const TextStyle(fontSize: 20),
                                ),
                              ),

                              // weather code icon
                              _TableCell(
                                alignment: .center,
                                child: getWeatherCodeIcon(
                                  weatherLocationData
                                      .weatherData!
                                      .daily
                                      .weatherCode[i],
                                  24,
                                ),
                              ),

                              // temperature min
                              _TableCell(
                                alignment: Alignment.centerRight,
                                child: Text(
                                  '${weatherLocationData.weatherData!.daily.temperature2mMin[i].round()}°',
                                  style: const TextStyle(
                                    fontSize: 20,
                                    color: textMuted,
                                  ),
                                ),
                              ),

                              // temperature max
                              _TableCell(
                                alignment: Alignment.centerRight,
                                child: Text(
                                  '${weatherLocationData.weatherData!.daily.temperature2mMax[i].round()}°',
                                  style: const TextStyle(fontSize: 20),
                                ),
                              ),

                              // temperature mean
                              _TableCell(
                                alignment: Alignment.center,
                                child: Text(
                                  '${weatherLocationData.weatherData!.daily.temperature2mMean[i].round()}°',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.white54,
                                  ),
                                ),
                              ),

                              // wind speed
                              _TableCell(
                                child: Text(
                                  '${weatherLocationData.weatherData!.daily.windSpeed10mMax[i].round()} km/h',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.white54,
                                  ),
                                ),
                              ),
                            ],
                          ),
                      ],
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
