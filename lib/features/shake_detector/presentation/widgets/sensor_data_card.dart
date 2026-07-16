import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../data/models/sensor_reading.dart';
import 'glass_panel.dart';

class SensorDataCard extends StatelessWidget {
  const SensorDataCard({
    required this.reading,
    required this.strengthProgress,
    required this.accentColor,
    super.key,
  });

  final SensorReading reading;
  final double strengthProgress;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.sensors_rounded,
                color: AppColors.lightBlue,
                size: 20,
              ),
              SizedBox(width: 9),
              Text(
                'DATA ACCELEROMETER',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.3,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          _AxisValue(
            axis: 'X',
            value: reading.x,
            color: const Color(0xFFFF6B8A),
          ),
          const SizedBox(height: 10),
          _AxisValue(
            axis: 'Y',
            value: reading.y,
            color: const Color(0xFF52E5A5),
          ),
          const SizedBox(height: 10),
          _AxisValue(
            axis: 'Z',
            value: reading.z,
            color: const Color(0xFF63A9FF),
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Intensitas gerakan',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ),
              Text(
                reading.strength.toStringAsFixed(2),
                style: TextStyle(
                  color: accentColor,
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 9),
          LayoutBuilder(
            builder: (context, constraints) {
              return Container(
                height: 11,
                decoration: BoxDecoration(
                  color: Colors.white.withAlpha(18),
                  borderRadius:
                      BorderRadius.circular(50),
                ),
                alignment: Alignment.centerLeft,
                child: AnimatedContainer(
                  duration:
                      const Duration(milliseconds: 120),
                  width: constraints.maxWidth *
                      strengthProgress,
                  decoration: BoxDecoration(
                    borderRadius:
                        BorderRadius.circular(50),
                    gradient: LinearGradient(
                      colors: [
                        const Color(0xFF168FFF),
                        accentColor,
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color:
                            accentColor.withAlpha(120),
                        blurRadius: 12,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _AxisValue extends StatelessWidget {
  const _AxisValue({
    required this.axis,
    required this.value,
    required this.color,
  });

  final String axis;
  final double value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 13,
        vertical: 11,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(10),
        borderRadius: BorderRadius.circular(13),
        border: Border.all(
          color: Colors.white.withAlpha(16),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 29,
            height: 29,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: color.withAlpha(30),
              borderRadius: BorderRadius.circular(9),
            ),
            child: Text(
              axis,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Sumbu $axis',
              style: const TextStyle(
                color: Color(0xFFB5C5D4),
                fontSize: 12,
              ),
            ),
          ),
          Text(
            value.toStringAsFixed(2),
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              fontFeatures: [
                FontFeature.tabularFigures(),
              ],
            ),
          ),
          const SizedBox(width: 5),
          const Text(
            'm/s²',
            style: TextStyle(
              color: Color(0xFF879BAD),
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}