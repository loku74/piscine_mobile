import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather App',
      home: const WeatherScreen(),
      theme: ThemeData(
        colorScheme: ColorScheme.dark(
          surface: Color(0x42424242),
          primary: Colors.lightBlueAccent,
        ),
        splashColor: Colors.transparent,
        splashFactory: NoSplash.splashFactory,
      ),
    );
  }
}

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  String _searchText = '';

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: TextField(
            onChanged: (value) => setState(() => _searchText = value),
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              labelText: 'Search location...',
              floatingLabelBehavior: FloatingLabelBehavior.never,
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: IconButton(
                icon: const Icon(Icons.location_pin),
                iconSize: 32,
                onPressed: () {
                  setState(() {
                    _searchText = "Geolocation";
                  });
                },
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
              Tab(icon: Icon(Icons.now_wallpaper), text: "Currently"),
              Tab(icon: Icon(Icons.today_rounded), text: "Today"),
              Tab(
                icon: Icon(Icons.calendar_view_week_rounded),
                text: "Next Week",
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            WeatherTabView(label: 'Currently', searchText: _searchText),
            WeatherTabView(label: 'Today', searchText: _searchText),
            WeatherTabView(label: 'Next Week', searchText: _searchText),
          ],
        ),
      ),
    );
  }
}

class WeatherTabView extends StatelessWidget {
  const WeatherTabView({
    super.key,
    required this.label,
    required this.searchText,
  });

  final String label;
  final String searchText;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label),
          if (searchText.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Text(
                searchText,
                style: TextStyle(color: Colors.lightBlueAccent, fontSize: 24),
              ),
            ),
        ],
      ),
    );
  }
}
