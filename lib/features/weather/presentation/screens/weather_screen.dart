import 'package:flutter/material.dart';
import '../widgets/app_header.dart';
import '../widgets/bottom_nav_bar.dart';

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1F29),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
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
              const Spacer(),
              const BottomNavBar(),
            ],
          ),
        ),
      ),
    );
  }
}