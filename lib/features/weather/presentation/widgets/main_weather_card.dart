import 'package:flutter/material.dart';

class MainWeatherCard extends StatelessWidget {
  final String temperature;
  final String description;

  const MainWeatherCard({
    super.key,
    required this.temperature,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    // You can adjust the top and bottom padding here to perfectly align
    // the text with the cloud in your specific background image.
    return Padding(
      padding: const EdgeInsets.only(top: 140.0, bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
        RichText(
          text: TextSpan(
            text: '$temperature°',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 55,
              fontWeight: FontWeight.w700,
              height: 1,
              
            ),
            children: const [
              TextSpan(
                text: ' C',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          description,
          style: const TextStyle(
            color: Color(0xFFB8C1D1),
            fontSize: 16,
          ),
        ),
      ],
      ),
    );
  }
}
