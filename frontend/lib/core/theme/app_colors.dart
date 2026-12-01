import 'package:flutter/material.dart';

// Shared brand, surface, and text colors used by the theme and individual widgets.
class AppColors {
  static const Color primary = Color(0xFF6524DF);
  static const Color secondary = Color(0xFF397DF5);
  static const Color accent = Color(0xFF08C9E8);
  static const Color background = Color(0xFFF8F7FD);
  static const Color surface = Colors.white;
  static const Color onPrimary = Colors.white;
  static const Color textPrimary = Color(0xFF211344);
  static const Color textSecondary = Color(0xFF6B6280);
  static const Color border = Color(0xFFE3DDF2);
  static const Color primaryLight = Color(0xFFF0EAFE);
  static const Color success = Color(0xFF4CAF50);
  static const Color failure = Color(0xFFF44336);

  // Blend the three brand colors for surfaces that need a gradient.
  static const LinearGradient brandGradient = LinearGradient(
    colors: [primary, secondary, accent],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}
