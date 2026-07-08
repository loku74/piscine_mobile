import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart';
import 'package:medium_weather_app/src/get_weather_data.dart';
import 'package:medium_weather_app/src/weather_location_data.dart';
import 'package:medium_weather_app/widgets/current_weather.dart';
import 'package:medium_weather_app/widgets/hourly_weather.dart';
import 'package:medium_weather_app/widgets/weekly_weather.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  String? _errorText;
  String? _searchErrorText;
  WeatherLocationData _weatherLocationData = WeatherLocationData();
  final SearchController _searchController = SearchController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _getLocation();
  }

  void _getLocation() async {
    bool serviceEnabled;
    LocationPermission permission;
    const locationError =
        "Location permissions are denied. Please enable them in settings.";

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() => _errorText = locationError);
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        setState(() => _errorText = locationError);
        return;
      }
    } else if (permission == LocationPermission.deniedForever) {
      setState(() => _errorText = locationError);
      return;
    }

    final LocationSettings locationSettings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 100,
    );

    try {
      final position = await Geolocator.getCurrentPosition(
        locationSettings: locationSettings,
      );
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );
      setState(() {
        _errorText = null;
        _weatherLocationData.name = placemarks[0].locality;
        _weatherLocationData.region = placemarks[0].administrativeArea;
        _weatherLocationData.country = placemarks[0].country;
        _weatherLocationData.latitude = position.latitude;
        _weatherLocationData.longitude = position.longitude;
        _searchController.text = _getLabel(_weatherLocationData);
      });

      _getWeather(position.latitude, position.longitude);
    } catch (e) {
      setState(
        () => _errorText =
            "Error while getting location. Please try again later.",
      );
    }
  }

  void _getWeather(double latitude, double longitude) async {
    try {
      final weatherData = await getWeatherData(latitude, longitude);
      setState(() {
        _weatherLocationData.weatherData = weatherData;
        _errorText = null;
      });
    } catch (e) {
      setState(
        () => _errorText =
            "Error while getting weather data. Please try again later.",
      );
    }
  }

  Future<List<dynamic>> _getLocations(String query) async {
    try {
      final response = await get(
        Uri.parse(
          "https://geocoding-api.open-meteo.com/v1/search?name=$query&count=10&language=en&format=json",
        ),
      );
      if (response.statusCode == 200) {
        _searchErrorText = null;
        final data = jsonDecode(response.body);
        final locations = data['results'] ?? [];
        return locations;
      }
    } catch (_) {
      setState(
        () => _searchErrorText =
            "Error while getting locations. Please try again later.",
      );
    }

    return [];
  }

  ({WeatherLocationData locationData, String weatherData})
  _getLocationAndWeatherData(dynamic location) {
    final locationData = WeatherLocationData(
      name: location['name']!,
      country: location['country'],
      region: location['admin1'],
    );

    return (locationData: locationData, weatherData: 'test');
  }

  String _getLabel(WeatherLocationData locationData) {
    return [
      locationData.name,
      locationData.country,
    ].where((value) => value != null).join(", ");
  }

  void _resetWeatherData() {
    setState(() {
      _weatherLocationData = WeatherLocationData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: SearchAnchor(
            viewBackgroundColor: Color(0xFF121212),
            searchController: _searchController,
            builder: (BuildContext context, SearchController controller) {
              return SearchBar(
                hintText: "Search location...",
                controller: controller,
                padding: const WidgetStatePropertyAll<EdgeInsets>(
                  EdgeInsets.symmetric(horizontal: 16.0),
                ),
                onTap: () {
                  controller.text = '';
                  controller.openView();
                },
                onChanged: (value) {
                  controller.openView();
                },
                leading: const Icon(Icons.search),
              );
            },
            suggestionsBuilder:
                (BuildContext context, SearchController controller) async {
                  final query = controller.text;
                  if (query.isEmpty) return [];

                  final locations = await _getLocations(query);
                  if (_searchErrorText != null) {
                    return [
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(
                          _searchErrorText!,
                          style: const TextStyle(
                            fontSize: 20,
                            color: Colors.red,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ];
                  }

                  return locations.map((location) {
                    final data = _getLocationAndWeatherData(location);

                    final label = _getLabel(data.locationData);

                    return ListTile(
                      title: Text(data.locationData.name!),
                      subtitle: Text(data.locationData.countryAndRegion),
                      onTap: () {
                        _resetWeatherData();
                        _getWeather(
                          location['latitude'],
                          location['longitude'],
                        );
                        _weatherLocationData = data.locationData;
                        controller.closeView(label);
                      },
                    );
                  }).toList();
                },
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: IconButton(
                icon: const Icon(Icons.location_pin),
                iconSize: 32,
                onPressed: _getLocation,
                color: Colors.lightBlueAccent,
              ),
            ),
          ],
        ),
        bottomNavigationBar: DecoratedBox(
          decoration: const BoxDecoration(color: Color(0xFF242424)),
          child: TabBar(
            onTap: (_) => HapticFeedback.lightImpact(),
            indicator: const UnderlineTabIndicator(
              borderSide: BorderSide(style: BorderStyle.none),
            ),
            tabs: const [
              Tab(icon: Icon(Icons.adjust), text: "Currently"),
              Tab(icon: Icon(Icons.today_rounded), text: "Today"),
              Tab(icon: Icon(Icons.calendar_view_week_rounded), text: "Weekly"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            WeatherCurrentTabView(
              weatherLocationData: _weatherLocationData,
              errorText: _errorText,
            ),
            WeatherHourlyTabView(
              weatherLocationData: _weatherLocationData,
              errorText: _errorText,
            ),
            WeatherWeeklyTabView(
              weatherLocationData: _weatherLocationData,
              errorText: _errorText,
            ),
          ],
        ),
      ),
    );
  }
}
