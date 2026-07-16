import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import 'glass_panel.dart';

class SummaryCards extends StatelessWidget {
  const SummaryCards({
    required this.shakeCount,
    required this.strength,
    required this.accentColor,
    super.key,
  });

  final int shakeCount;
  final double strength;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: GlassPanel(
            child: _SummaryItem(
              icon: Icons.waves_rounded,
              label: 'Total goyangan',
              value: '$shakeCount',
              color: accentColor,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: GlassPanel(
            child: _SummaryItem(
              icon: Icons.speed_rounded,
              label: 'Kekuatan',
              value: strength.toStringAsFixed(1),
              color: AppColors.blueAccent,
            ),
          ),
        ),
      ],
    );
  }
}

class _SummaryItem extends StatelessWidget {
  const _SummaryItem({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(
          icon,
          color: color,
          size: 25,
        ),
        const SizedBox(height: 9),
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 24,
            fontWeight: FontWeight.w800,
            shadows: [
              Shadow(
                color: color.withAlpha(120),
                blurRadius: 14,
              ),
            ],
          ),
        ),
        const SizedBox(height: 3),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Color(0xFFAABBCB),
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}