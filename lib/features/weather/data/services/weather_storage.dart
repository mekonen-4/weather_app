import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/weather_model.dart';

class WeatherStorage {
  static const String _key = 'weather_history';

  Future<void> saveWeather(WeatherData data) async {
    final prefs = await SharedPreferences.getInstance();
    
    // Get existing history
    final historyList = await getWeatherHistory();
    
    // Add new data at the beginning
    historyList.insert(0, data);
    
    // Keep only the last 10 entries to avoid filling storage
    if (historyList.length > 10) {
      historyList.removeLast();
    }
    
    // Save back to SharedPreferences
    final jsonList = historyList.map((e) => json.encode(e.toJson())).toList();
    await prefs.setStringList(_key, jsonList);
  }

  Future<List<WeatherData>> getWeatherHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = prefs.getStringList(_key) ?? [];
    
    return jsonList.map((jsonStr) {
      final map = json.decode(jsonStr) as Map<String, dynamic>;
      return WeatherData.fromJson(map);
    }).toList();
  }
}
