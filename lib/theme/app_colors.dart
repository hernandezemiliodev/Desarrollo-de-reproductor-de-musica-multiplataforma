import 'package:flutter/material.dart';

class AppColors {
  static const Color backgroundDark = Color(0xFF000000);
  static const Color backgroundSecondary = Color(0xFF0A0A0A);
  static const Color surface = Color(0xFF1C1C1E);
  static const Color surfaceElevated = Color(0xFF2C2C2E);

  static const Color accentGold = Color(0xFFFFD700);
  static const Color accentGoldLight = Color(0xFFFFE44D);
  static const Color accentGoldDark = Color(0xFFCCAA00);

  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFEBEBF5);
  static const Color textTertiary = Color(0xFF8E8E93);

  static const Color controlActive = accentGold;
  static const Color controlInactive = Color(0xFF3A3A3C);
  static const Color controlHover = Color(0xFF48484A);

  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      backgroundDark,
      backgroundSecondary,
      backgroundDark,
    ],
  );

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      accentGold,
      accentGoldLight,
      accentGoldDark,
    ],
  );

  static List<BoxShadow> get elegantShadow => [
    BoxShadow(
      color: Colors.black.withOpacity(0.3),
      blurRadius: 20,
      spreadRadius: 0,
      offset: const Offset(0, 10),
    ),
    BoxShadow(
      color: accentGold.withOpacity(0.1),
      blurRadius: 30,
      spreadRadius: 0,
      offset: const Offset(0, 0),
    ),
  ];

  static List<BoxShadow> get subtleShadow => [
    BoxShadow(
      color: accentGold.withOpacity(0.25),
      blurRadius: 10,
      spreadRadius: 1,
      offset: const Offset(0, 4),
    ),
  ];
}
