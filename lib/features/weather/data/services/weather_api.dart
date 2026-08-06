import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';
import 'weather_storage.dart';

class WeatherApi {
  static const String _url =
      'https://api.open-meteo.com/v1/forecast?latitude=8.9806&longitude=38.7578&current=temperature_2m,relative_humidity_2m,apparent_temperature,precipitation,weather_code,wind_speed_10m,wind_direction_10m';

  final WeatherStorage _storage = WeatherStorage();

  Future<WeatherData> fetchCurrentWeather() async {
    final response = await http.get(Uri.parse(_url));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      final weather = WeatherData.fromApiJson(data);
      
      // Save the fetched data to local history
      await _storage.saveWeather(weather);
      
      return weather;
    } else {
      throw Exception('Failed to load weather data');
    }
  }
}
