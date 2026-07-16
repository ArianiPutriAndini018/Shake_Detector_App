import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import '../features/shake_detector/presentation/screens/shake_detector_screen.dart';

class ShakeDetectorApp extends StatelessWidget {
  const ShakeDetectorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ariani Shake Detector',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const ShakeDetectorPage(),
    );
  }
}