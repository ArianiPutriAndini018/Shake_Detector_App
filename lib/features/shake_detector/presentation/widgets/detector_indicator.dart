import 'package:flutter/material.dart';

class DetectorIndicator extends StatelessWidget {
  const DetectorIndicator({
    required this.animation,
    required this.isListening,
    required this.isShakeDetected,
    required this.accentColor,
    super.key,
  });

  final Animation<double> animation;
  final bool isListening;
  final bool isShakeDetected;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final double pulse = isListening
            ? 1 + (animation.value * 0.045)
            : 1;

        return Transform.scale(
          scale: pulse,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            width: 210,
            height: 210,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: accentColor.withAlpha(90),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: accentColor.withAlpha(
                    isShakeDetected ? 145 : 60,
                  ),
                  blurRadius:
                      isShakeDetected ? 65 : 40,
                  spreadRadius:
                      isShakeDetected ? 10 : 2,
                ),
              ],
            ),
            child: Center(
              child: AnimatedScale(
                scale: isShakeDetected ? 1.15 : 1,
                duration:
                    const Duration(milliseconds: 180),
                curve: Curves.easeOutBack,
                child: Container(
                  width: 158,
                  height: 158,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        accentColor.withAlpha(115),
                        const Color(0xFF1167B1)
                            .withAlpha(80),
                      ],
                    ),
                    border: Border.all(
                      color: Colors.white.withAlpha(65),
                    ),
                  ),
                  child: Icon(
                    isShakeDetected
                        ? Icons.vibration_rounded
                        : Icons
                            .screen_rotation_alt_rounded,
                    size: 72,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}