import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF1A73E8);
  static const Color secondary = Color(0xFF0052CC);
  static const Color background = Color(0xFF1A73E8);
  static const Color white = Colors.white;
  static const Color grey = Colors.grey;
  
  static const LinearGradient splashGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF1A73E8),
      Color(0xFF0052CC),
    ],
  );
}
