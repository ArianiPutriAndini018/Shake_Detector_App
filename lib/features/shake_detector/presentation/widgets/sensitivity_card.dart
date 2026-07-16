import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import 'glass_panel.dart';

class SensitivityCard extends StatelessWidget {
  const SensitivityCard({
    required this.threshold,
    required this.accentColor,
    required this.onChanged,
    super.key,
  });

  final double threshold;
  final Color accentColor;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Sensitivitas',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'Nilai rendah lebih mudah mendeteksi.',
                      style: TextStyle(
                        color: Color(0xFF9FB2C4),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: accentColor.withAlpha(25),
                  borderRadius:
                      BorderRadius.circular(12),
                  border: Border.all(
                    color: accentColor.withAlpha(65),
                  ),
                ),
                child: Text(
                  threshold.toStringAsFixed(1),
                  style: TextStyle(
                    color: accentColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: accentColor,
              inactiveTrackColor:
                  Colors.white.withAlpha(25),
              thumbColor: Colors.white,
              overlayColor:
                  accentColor.withAlpha(30),
              trackHeight: 4,
            ),
            child: Slider(
              min: 6,
              max: 24,
              divisions: 36,
              value: threshold,
              onChanged: onChanged,
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Sensitif',
                  style: TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 10,
                  ),
                ),
                Text(
                  'Kurang sensitif',
                  style: TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}