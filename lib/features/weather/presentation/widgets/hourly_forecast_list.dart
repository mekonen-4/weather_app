import 'package:flutter/material.dart';
import '../../data/models/weather_model.dart';

class HourlyForecastList extends StatelessWidget {
  final List<WeatherData> history;

  const HourlyForecastList({
    super.key,
    required this.history,
  });

  IconData _getWeatherIcon(int code) {
    if (code <= 1) return Icons.wb_sunny_rounded;
    if (code <= 3) return Icons.cloud;
    if (code >= 71 && code <= 86) return Icons.ac_unit;
    return Icons.cloudy_snowing; // Rain/Drizzle/Thunderstorm
  }

  String _formatTime(DateTime time) {
    final hour = time.hour == 0 ? 12 : (time.hour > 12 ? time.hour - 12 : time.hour);
    final ampm = time.hour >= 12 ? 'pm' : 'am';
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute$ampm';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: const [
            Icon(Icons.history_rounded, color: Colors.white, size: 20),
            SizedBox(width: 8),
            Text(
              'Weather History',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 130,
          child: history.isEmpty 
              ? const Center(
                  child: Text(
                    'No history yet',
                    style: TextStyle(color: Colors.white54),
                  ),
                )
              : ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: history.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final item = history[index];
                    return _ForecastItem(
                      time: _formatTime(item.timestamp),
                      temp: '${item.temperature.round()}°',
                      icon: _getWeatherIcon(item.weatherCode),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

class _ForecastItem extends StatelessWidget {
  final String time;
  final String temp;
  final IconData icon;

  const _ForecastItem({
    required this.time,
    required this.temp,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Ink(
        decoration: BoxDecoration(
          color: const Color(0xFF1B2236).withOpacity(0.88),
          borderRadius: BorderRadius.circular(16),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {}, // Enables hover/splash
          hoverColor: Colors.white.withOpacity(0.1),
          splashColor: Colors.white.withOpacity(0.2),
          child: Container(
            width: 74,
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.white.withOpacity(0.4),
                        blurRadius: 16.0,
                        spreadRadius: 2.0,
                      ),
                    ],
                  ),
                  child: Icon(
                    icon,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  time,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  temp,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
