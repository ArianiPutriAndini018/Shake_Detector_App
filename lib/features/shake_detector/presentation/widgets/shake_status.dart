import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';

class ShakeStatus extends StatelessWidget {
  const ShakeStatus({
    required this.isListening,
    required this.isShakeDetected,
    required this.accentColor,
    super.key,
  });

  final bool isListening;
  final bool isShakeDetected;
  final Color accentColor;

  String get title {
    if (isShakeDetected) {
      return 'GOYANGAN TERDETEKSI';
    }

    if (isListening) {
      return 'MENUNGGU GOYANGAN';
    }

    return 'SENSOR DIHENTIKAN';
  }

  String get description {
    if (isShakeDetected) {
      return 'Perangkat bergerak melewati batas sensitivitas.';
    }

    if (isListening) {
      return 'Pegang perangkat lalu goyangkan dengan aman.';
    }

    return 'Aktifkan sensor untuk memulai deteksi.';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          child: Text(
            title,
            key: ValueKey<String>(title),
            textAlign: TextAlign.center,
            style: TextStyle(
              color: accentColor,
              fontSize: 14,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.5,
              shadows: [
                Shadow(
                  color: accentColor.withAlpha(150),
                  blurRadius: 16,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          description,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}