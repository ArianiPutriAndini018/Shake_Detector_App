import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import 'glass_panel.dart';

class ShakeHeader extends StatelessWidget {
  const ShakeHeader({
    required this.isListening,
    required this.accentColor,
    super.key,
  });

  final bool isListening;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    final Color statusColor = isListening
        ? AppColors.idleAccent
        : AppColors.danger;

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'ARIANI PUTRI ANDINI',
                style: TextStyle(
                  color: AppColors.lightBlue,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 3,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'Shake Detector',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 27,
                  fontWeight: FontWeight.w800,
                  shadows: [
                    Shadow(
                      color: accentColor.withAlpha(110),
                      blurRadius: 20,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Gerakkan perangkat untuk menguji sensor.',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        GlassPanel(
          borderRadius: 50,
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 9,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: statusColor,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: statusColor.withAlpha(150),
                      blurRadius: 10,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 7),
              Text(
                isListening ? 'AKTIF' : 'NONAKTIF',
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}