import 'package:flutter/material.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 76,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF1B2236),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: const [
          _NavItem(
            icon: Icons.home_rounded,
            isActive: true,
          ),
          _NavItem(icon: Icons.search_rounded),
          _NavItem(icon: Icons.notifications_none_rounded),
          _NavItem(icon: Icons.map_outlined),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final bool isActive;

  const _NavItem({
    required this.icon,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: IconButton(
        onPressed: () {}, // Enables built-in hover and splash
        hoverColor: Colors.white.withOpacity(0.1),
        splashColor: Colors.white.withOpacity(0.2),
        highlightColor: Colors.transparent,
        icon: Container(
          decoration: isActive
              ? BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.white.withOpacity(0.4),
                      blurRadius: 16.0,
                      spreadRadius: 2.0,
                    ),
                  ],
                )
              : null,
          child: Icon(
            icon,
            color: isActive ? Colors.white : const Color(0xFF8D97AA),
            size: 28,
          ),
        ),
      ),
    );
  }
}
