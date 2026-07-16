import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_durations.dart';
import '../controllers/shake_detector_controller.dart';
import '../widgets/detector_indicator.dart';
import '../widgets/glass_panel.dart';
import '../widgets/glow_blob.dart';
import '../widgets/sensor_data_card.dart';
import '../widgets/shake_action_buttons.dart';
import '../widgets/shake_header.dart';
import '../widgets/shake_status.dart';
import '../widgets/sensitivity_card.dart';
import '../widgets/summary_cards.dart';

class ShakeDetectorPage extends StatefulWidget {
  const ShakeDetectorPage({super.key});

  @override
  State<ShakeDetectorPage> createState() =>
      _ShakeDetectorPageState();
}

class _ShakeDetectorPageState
    extends State<ShakeDetectorPage>
    with SingleTickerProviderStateMixin {
  late final ShakeDetectorController _controller;
  late final AnimationController _pulseController;

  @override
  void initState() {
    super.initState();

    _controller = ShakeDetectorController();

    _pulseController = AnimationController(
      vsync: this,
      duration: AppDurations.pulseAnimation,
    )..repeat(reverse: true);

    _controller.start();
  }

  @override
  void dispose() {
    _controller.dispose();
    _pulseController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final Color accentColor =
            _controller.isShakeDetected
                ? AppColors.detectedAccent
                : AppColors.idleAccent;

        final List<Color> backgroundColors =
            _controller.isShakeDetected
                ? AppColors.detectedBackground
                : AppColors.idleBackground;

        return Scaffold(
          body: AnimatedContainer(
            duration:
                AppDurations.backgroundAnimation,
            curve: Curves.easeOutCubic,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: backgroundColors,
              ),
            ),
            child: Stack(
              children: [
                Positioned(
                  top: -120,
                  right: -100,
                  child: GlowBlob(
                    size: 300,
                    color: accentColor,
                  ),
                ),
                const Positioned(
                  bottom: -140,
                  left: -100,
                  child: GlowBlob(
                    size: 320,
                    color: Color(0xFF148AFF),
                  ),
                ),
                SafeArea(
                  child: Center(
                    child: ConstrainedBox(
                      constraints:
                          const BoxConstraints(
                        maxWidth: 560,
                      ),
                      child: SingleChildScrollView(
                        padding:
                            const EdgeInsets.fromLTRB(
                          20,
                          20,
                          20,
                          32,
                        ),
                        child: Column(
                          children: [
                            ShakeHeader(
                              isListening:
                                  _controller.isListening,
                              accentColor: accentColor,
                            ),
                            const SizedBox(height: 34),
                            DetectorIndicator(
                              animation:
                                  _pulseController,
                              isListening:
                                  _controller.isListening,
                              isShakeDetected:
                                  _controller
                                      .isShakeDetected,
                              accentColor: accentColor,
                            ),
                            const SizedBox(height: 24),
                            ShakeStatus(
                              isListening:
                                  _controller.isListening,
                              isShakeDetected:
                                  _controller
                                      .isShakeDetected,
                              accentColor: accentColor,
                            ),
                            const SizedBox(height: 28),
                            SummaryCards(
                              shakeCount:
                                  _controller.shakeCount,
                              strength:
                                  _controller
                                      .reading.strength,
                              accentColor: accentColor,
                            ),
                            const SizedBox(height: 16),
                            SensorDataCard(
                              reading:
                                  _controller.reading,
                              strengthProgress:
                                  _controller
                                      .strengthProgress,
                              accentColor: accentColor,
                            ),
                            const SizedBox(height: 16),
                            SensitivityCard(
                              threshold:
                                  _controller.threshold,
                              accentColor: accentColor,
                              onChanged:
                                  _controller.setThreshold,
                            ),
                            if (!_controller
                                .sensorAvailable) ...[
                              const SizedBox(height: 16),
                              GlassPanel(
                                child: Row(
                                  crossAxisAlignment:
                                      CrossAxisAlignment
                                          .start,
                                  children: [
                                    const Icon(
                                      Icons
                                          .error_outline_rounded,
                                      color:
                                          AppColors.danger,
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        _controller
                                                .errorMessage ??
                                            'Sensor tidak tersedia.',
                                        style:
                                            const TextStyle(
                                          color: AppColors
                                              .errorText,
                                          fontSize: 12,
                                          height: 1.5,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                            const SizedBox(height: 22),
                            ShakeActionButtons(
                              isListening:
                                  _controller.isListening,
                              accentColor: accentColor,
                              onToggle: () {
                                _controller.toggle();
                              },
                              onReset:
                                  _controller.resetCounter,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}