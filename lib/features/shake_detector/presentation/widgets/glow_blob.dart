import 'dart:ui';

import 'package:flutter/material.dart';

class GlowBlob extends StatelessWidget {
  const GlowBlob({
    required this.size,
    required this.color,
    super.key,
  });

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: ImageFiltered(
        imageFilter: ImageFilter.blur(
          sigmaX: 50,
          sigmaY: 50,
        ),
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: color.withAlpha(70),
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}