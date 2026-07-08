import 'dart:convert';
import 'dart:ui';

import 'package:advanced_weather_app/constants/colors.dart';
import 'package:advanced_weather_app/widgets/weather_container.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart';
import 'package:advanced_weather_app/src/get_weather_data.dart';
import 'package:advanced_weather_app/src/weather_location_data.dart';
import 'package:advanced_weather_app/widgets/current_weather.dart';
import 'package:advanced_weather_app/widgets/hourly_weather.dart';
import 'package:advanced_weather_app/widgets/weekly_weather.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  String? _errorText;
  String? _searchErrorText;
  WeatherLocationData _weatherLocationData = WeatherLocationData();
  final TextEditingController _searchTextController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  List<dynamic> _suggestions = [];
  bool _showSuggestions = false;

  @override
  void initState() {
    super.initState();
    _searchFocusNode.addListener(() {
      if (!_searchFocusNode.hasFocus) {
        setState(() => _showSuggestions = false);
      }
    });
    _getLocation();
  }

  @override
  void dispose() {
    _searchTextController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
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
      _errorText = null;
      final position = await Geolocator.getCurrentPosition(
        locationSettings: locationSettings,
      );
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );
      setState(() {
        _weatherLocationData.name = placemarks[0].locality;
        _weatherLocationData.region = placemarks[0].administrativeArea;
        _weatherLocationData.country = placemarks[0].country;
        _weatherLocationData.latitude = position.latitude;
        _weatherLocationData.longitude = position.longitude;
        _searchTextController.text = _getLabel(_weatherLocationData);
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
      _errorText = null;
      final weatherData = await getWeatherData(latitude, longitude);
      setState(() {
        _weatherLocationData.weatherData = weatherData;
      });
    } catch (e) {
      setState(
        () => _errorText =
            "Error while getting weather data. Please try again later.",
      );
    }
  }

  Future<void> _onSearchChanged(String query) async {
    if (query.isEmpty) {
      setState(() {
        _suggestions = [];
        _showSuggestions = false;
      });
      return;
    }

    try {
      final response = await get(
        Uri.parse(
          "https://geocoding-api.open-meteo.com/v1/search?name=$query&count=5&language=en&format=json",
        ),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          _searchErrorText = null;
          _suggestions = data['results'] ?? [];
          _showSuggestions = true;
        });
      }
    } catch (_) {
      setState(() {
        _searchErrorText =
            "Error while getting locations. Please try again later.";
        _showSuggestions = true;
      });
    }
  }

  void _selectLocation(dynamic location) {
    final locationData = WeatherLocationData(
      name: location['name'],
      country: location['country'],
      region: location['admin1'],
    );
    final label = _getLabel(locationData);

    setState(() {
      _weatherLocationData = WeatherLocationData();
      _weatherLocationData = locationData;
      _searchTextController.text = label;
      _showSuggestions = false;
      _suggestions = [];
    });

    _searchFocusNode.unfocus();
    _getWeather(location['latitude'], location['longitude']);
  }

  String _getLabel(WeatherLocationData locationData) {
    return [
      locationData.name,
      locationData.country,
    ].where((value) => value != null).join(", ");
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/background.jpg'),
          fit: BoxFit.cover,
        ),
      ),
      child: DefaultTabController(
        length: 3,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            title: Row(
              spacing: 16.0,
              children: [
                Expanded(
                  child: CupertinoSearchTextField(
                    borderRadius: BorderRadius.all(Radius.circular(16.0)),
                    padding: EdgeInsetsGeometry.symmetric(horizontal: 8.0),
                    itemSize: 24,
                    controller: _searchTextController,
                    focusNode: _searchFocusNode,
                    placeholder: 'Search location...',
                    style: const TextStyle(color: Colors.white),
                    onChanged: _onSearchChanged,
                    onSuffixTap: () {
                      _searchTextController.clear();
                      setState(() {
                        _suggestions = [];
                        _showSuggestions = false;
                      });
                    },
                  ),
                ),
                GestureDetector(
                  onTap: _getLocation,
                  child: WeatherContainer(
                    borderRadius: 50,
                    padding: EdgeInsets.zero,
                    opacity: 0.15,
                    width: 36,
                    height: 36,
                    child: const Icon(
                      Icons.location_pin,
                      color: Colors.white70,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: DecoratedBox(
            decoration: BoxDecoration(color: Colors.transparent),
            child: TabBar(
              unselectedLabelColor: Colors.white70,
              indicator: const UnderlineTabIndicator(
                borderSide: BorderSide(style: BorderStyle.none),
              ),
              tabs: const [
                Tab(icon: Icon(Icons.adjust), text: "Currently"),
                Tab(icon: Icon(Icons.today_rounded), text: "Today"),
                Tab(
                  icon: Icon(Icons.calendar_view_week_rounded),
                  text: "Weekly",
                ),
              ],
            ),
          ),
          body: Stack(
            children: [
              TabBarView(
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

              if (_showSuggestions)
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: ClipRRect(
                      borderRadius: const BorderRadius.all(Radius.circular(12)),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 17),
                        child: Container(
                          decoration: BoxDecoration(
                            color: appDark.withValues(alpha: .8),
                            borderRadius: const BorderRadius.vertical(
                              bottom: Radius.circular(16),
                            ),
                          ),
                          child: _searchErrorText != null
                              ? Padding(
                                  padding: const EdgeInsets.all(24.0),
                                  child: Text(
                                    _searchErrorText!,
                                    style: const TextStyle(
                                      color: appError,
                                      fontSize: 16,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                )
                              : _suggestions.isEmpty
                              ? const Padding(
                                  padding: EdgeInsets.all(24.0),
                                  child: Text(
                                    'No results found',
                                    style: TextStyle(
                                      color: textMuted,
                                      fontSize: 16,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                )
                              : Material(
                                  color: Colors.transparent,
                                  child: ListView.separated(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    itemCount: _suggestions.length,
                                    separatorBuilder: (_, _) => const Divider(
                                      height: 1,
                                      color: Colors.white12,
                                    ),
                                    itemBuilder: (context, i) {
                                      final location = _suggestions[i];
                                      final regionParts = [
                                        location['admin1'],
                                        location['country'],
                                      ].where((v) => v != null).join(', ');
                                      return ListTile(
                                        title: Text(
                                          location['name'],
                                          style: const TextStyle(
                                            color: Colors.white,
                                          ),
                                        ),
                                        subtitle: Text(
                                          regionParts,
                                          style: const TextStyle(
                                            color: Colors.grey,
                                            fontSize: 14,
                                          ),
                                        ),
                                        onTap: () => _selectLocation(location),
                                      );
                                    },
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
