import 'package:flutter/material.dart';

class WeatherMetricsRow extends StatelessWidget {
  final String windSpeed;
  final String humidity;
  final String precipitation;

  const WeatherMetricsRow({
    super.key,
    required this.windSpeed,
    required this.humidity,
    required this.precipitation,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _MetricItem(icon: Icons.air_rounded, value: windSpeed),
          _MetricItem(icon: Icons.water_drop_outlined, value: humidity),
          _MetricItem(icon: Icons.umbrella_outlined, value: precipitation),
        ],
      ),
    );
  }
}

class _MetricItem extends StatelessWidget {
  final IconData icon;
  final String value;

  const _MetricItem({
    required this.icon,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () {}, // Enables hover/splash
        hoverColor: Colors.white.withOpacity(0.1),
        splashColor: Colors.white.withOpacity(0.2),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: Colors.white, size: 24),
              const SizedBox(width: 8),
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
