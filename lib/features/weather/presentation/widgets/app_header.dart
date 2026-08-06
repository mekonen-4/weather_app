import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class AppHeader extends StatelessWidget {
  final String city;
  final String country;
  final VoidCallback? onMenuPressed;
  final VoidCallback? onCalendarPressed;

  const AppHeader({
    super.key,
    required this.city,
    required this.country,
    this.onMenuPressed,
    this.onCalendarPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Top Navigation Bar (Menu and Calendar icons)
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              onPressed: onMenuPressed,
              hoverColor: Colors.white.withOpacity(0.1),
              splashColor: Colors.white.withOpacity(0.2),
              highlightColor: Colors.transparent,
              icon: const Icon(
                Icons.notes_rounded, // Matches the two-line menu style
                color: AppColors.textPrimary,
                size: 26,
              ),
              splashRadius: 24,
            ),
            IconButton(
              onPressed: onCalendarPressed,
              hoverColor: Colors.white.withOpacity(0.1),
              splashColor: Colors.white.withOpacity(0.2),
              highlightColor: Colors.transparent,
              icon: const Icon(
                Icons.calendar_month_outlined,
                color: AppColors.textPrimary,
                size: 24,
              ),
              splashRadius: 24,
            ),
          ],
        ),
        const SizedBox(height: 12),
        // Location Header Text
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            text: city,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
              letterSpacing: 0.3,
            ),
            children: [
              TextSpan(
                text: ', $country',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}