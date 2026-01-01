import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color background = Color(0xFF121212);
  static const Color surface = Color(0xFF1A1A1A);
  
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFFB3B3B3);
  static const Color textTertiary = Color(0xFF808080);
  
  static const Color borderLight = Color(0x1AFFFFFF);
  static const Color borderMedium = Color(0x33FFFFFF);
  
  static const Color accent = Colors.white;
  static const Color accentDark = Colors.black;
  
  static const Color success = Colors.green;
  static const Color error = Colors.red;
  static const Color warning = Colors.orange;
  
  static const Color seatAvailable = Color(0xFF4A4A4A);
  static const Color seatSelected = Colors.white;
  static const Color seatBooked = Color(0xFF2A2A2A);
  
  static Color whiteWithOpacity(double opacity) {
    return Colors.white.withValues(alpha: opacity);
  }
  
  static Color blackWithOpacity(double opacity) {
    return Colors.black.withValues(alpha: opacity);
  }
}

