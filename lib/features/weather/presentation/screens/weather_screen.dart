import 'package:flutter/material.dart';
import '../../data/services/weather_api.dart';
import '../../data/models/weather_model.dart';
import '../../data/services/weather_storage.dart';
import '../widgets/app_header.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/hourly_forecast_list.dart';
import '../widgets/main_weather_card.dart';
import '../widgets/weather_metrics_row.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  late Future<void> _initFuture;
  WeatherData? _currentWeather;
  List<WeatherData> _history = [];
  
  final WeatherApi _weatherApi = WeatherApi();
  final WeatherStorage _weatherStorage = WeatherStorage();

  @override
  void initState() {
    super.initState();
    _initFuture = _loadData();
  }

  Future<void> _loadData() async {
    _currentWeather = await _weatherApi.fetchCurrentWeather();
    _history = await _weatherStorage.getWeatherHistory();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/1.png'),
            fit: BoxFit.cover,
            alignment: Alignment.center,
          ),
        ),
        child: SafeArea(
          child: FutureBuilder<void>(
            future: _initFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator(color: Colors.white));
              } else if (snapshot.hasError) {
                return Center(
                  child: Text(
                    'Error loading data\n${snapshot.error}',
                    style: const TextStyle(color: Colors.white),
                    textAlign: TextAlign.center,
                  ),
                );
              } else {
                final weather = _currentWeather!;
                return Padding(
                  padding: const EdgeInsets.fromLTRB(16.0, 18.0, 16.0, 18.0),
                  child: Column(
                    children: [
                      AppHeader(
                        city: 'Addis Ababa',
                        country: 'Ethiopia',
                        onMenuPressed: () {},
                        onCalendarPressed: () {},
                      ),
                      const Spacer(flex: 2),
                      MainWeatherCard(
                        temperature: weather.temperature.round().toString(),
                        description: weather.description,
                      ),
                      const Spacer(flex: 2),
                      WeatherMetricsRow(
                        windSpeed: '${weather.windSpeed} km/h',
                        humidity: '${weather.humidity}%',
                        precipitation: '${weather.precipitation} mm',
                      ),
                      const Spacer(flex: 2),
                      HourlyForecastList(history: _history),
                      const Spacer(flex: 1),
                      const BottomNavBar(),
                    ],
                  ),
                );
              }
            },
          ),
        ),
      ),
    );
  }
}