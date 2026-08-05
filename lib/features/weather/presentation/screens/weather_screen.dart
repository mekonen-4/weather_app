import 'package:flutter/material.dart';
import '../widgets/app_header.dart';
import '../widgets/bottom_nav_bar.dart';

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/weather_background.png'),
            fit: BoxFit.cover,
            alignment: Alignment.center,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16.0, 18.0, 16.0, 18.0),
            child: Column(
              children: [
                AppHeader(
                  city: 'Mumbai',
                  country: 'India',
                  onMenuPressed: () {
                    // Handle menu open
                  },
                  onCalendarPressed: () {
                    // Handle calendar open
                  },
                ),
                const SizedBox(height: 40),
                Expanded(
                  child: Container(
                    width: double.infinity,
                  ),
                ),
                const SizedBox(height: 24),
                const BottomNavBar(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}