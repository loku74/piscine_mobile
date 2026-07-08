class CurrentWeather {
  final DateTime time;
  final double temperature2m;
  final int weatherCode;
  final double windSpeed10m;

  const CurrentWeather({
    required this.time,
    required this.temperature2m,
    required this.weatherCode,
    required this.windSpeed10m,
  });

  factory CurrentWeather.fromJson(Map<String, dynamic> json) {
    return CurrentWeather(
      time: DateTime.parse(json['time'] as String),
      temperature2m: (json['temperature_2m'] as num).toDouble(),
      weatherCode: (json['weather_code'] as num).toInt(),
      windSpeed10m: (json['wind_speed_10m'] as num).toDouble(),
    );
  }

  @override
  String toString() =>
      'CurrentWeather(time: $time, temperature2m: $temperature2m, '
      'weatherCode: $weatherCode, windSpeed10m: $windSpeed10m)';
}

class HourlyWeather {
  final List<DateTime> time;
  final List<double> temperature2m;
  final List<int> weatherCode;
  final List<double> windSpeed10m;

  const HourlyWeather({
    required this.time,
    required this.temperature2m,
    required this.weatherCode,
    required this.windSpeed10m,
  });

  factory HourlyWeather.fromJson(Map<String, dynamic> json) {
    return HourlyWeather(
      time: (json['time'] as List)
          .map((t) => DateTime.parse(t as String))
          .toList(),
      temperature2m: (json['temperature_2m'] as List)
          .map((v) => (v as num).toDouble())
          .toList(),
      weatherCode: (json['weather_code'] as List)
          .map((v) => (v as num).toInt())
          .toList(),
      windSpeed10m: (json['wind_speed_10m'] as List)
          .map((v) => (v as num).toDouble())
          .toList(),
    );
  }

  ({DateTime time, double temperature2m, int weatherCode, double windSpeed10m})
  atIndex(int i) => (
    time: time[i],
    temperature2m: temperature2m[i],
    weatherCode: weatherCode[i],
    windSpeed10m: windSpeed10m[i],
  );

  int get length => time.length;

  @override
  String toString() => 'HourlyWeather(entries: ${time.length})';
}

class DailyWeather {
  final List<DateTime> time;
  final List<double> temperature2mMin;
  final List<double> temperature2mMax;
  final List<int> weatherCode;
  final List<double> windSpeed10mMax;
  final List<double> temperature2mMean;

  const DailyWeather({
    required this.time,
    required this.temperature2mMin,
    required this.temperature2mMax,
    required this.weatherCode,
    required this.windSpeed10mMax,
    required this.temperature2mMean,
  });

  factory DailyWeather.fromJson(Map<String, dynamic> json) {
    return DailyWeather(
      time: (json['time'] as List)
          .map((t) => DateTime.parse(t as String))
          .toList(),
      temperature2mMin: (json['temperature_2m_min'] as List)
          .map((v) => (v as num).toDouble())
          .toList(),
      temperature2mMax: (json['temperature_2m_max'] as List)
          .map((v) => (v as num).toDouble())
          .toList(),
      weatherCode: (json['weather_code'] as List)
          .map((v) => (v as num).toInt())
          .toList(),
      windSpeed10mMax: (json['wind_speed_10m_max'] as List)
          .map((v) => (v as num).toDouble())
          .toList(),
      temperature2mMean: (json['temperature_2m_mean'] as List)
          .map((v) => (v as num).toDouble())
          .toList(),
    );
  }

  ({
    DateTime time,
    double temperature2mMin,
    double temperature2mMax,
    int weatherCode,
    double windSpeed10m,
    double temperature2mMean,
  })
  atIndex(int i) => (
    time: time[i],
    temperature2mMin: temperature2mMin[i],
    temperature2mMax: temperature2mMax[i],
    weatherCode: weatherCode[i],
    windSpeed10m: windSpeed10mMax[i],
    temperature2mMean: temperature2mMean[i],
  );

  int get length => time.length;

  @override
  String toString() => 'DailyWeather(entries: ${time.length})';
}

class WeatherData {
  final CurrentWeather current;
  final HourlyWeather hourly;
  final DailyWeather daily;

  const WeatherData({
    required this.current,
    required this.hourly,
    required this.daily,
  });

  @override
  String toString() =>
      'WeatherData(current: $current, hourly: $hourly, daily: $daily)';
}
