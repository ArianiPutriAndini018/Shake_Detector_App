import 'package:flutter/material.dart';

abstract final class AppColors {
  static const Color idleAccent = Color(0xFF35E9D1);
  static const Color detectedAccent = Color(0xFFFF4FD8);

  static const Color blueAccent = Color(0xFF58A6FF);
  static const Color lightBlue = Color(0xFF8BEFFF);

  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFFB8C9D9);
  static const Color textMuted = Color(0xFF8FA5B8);

  static const Color danger = Color(0xFFFF718B);
  static const Color errorText = Color(0xFFFFB4C0);

  static const List<Color> idleBackground = [
    Color(0xFF04111F),
    Color(0xFF08223E),
    Color(0xFF073344),
  ];

  static const List<Color> detectedBackground = [
    Color(0xFF240631),
    Color(0xFF4C0F53),
    Color(0xFF102B51),
  ];
}