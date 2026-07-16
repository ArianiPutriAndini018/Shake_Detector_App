import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../../core/constants/app_durations.dart';
import '../../data/models/sensor_reading.dart';
import '../../data/services/accelerometer_service.dart';

class ShakeDetectorController extends ChangeNotifier {
  ShakeDetectorController({
    AccelerometerService? accelerometerService,
  }) : _accelerometerService =
            accelerometerService ?? AccelerometerService();

  final AccelerometerService _accelerometerService;

  SensorReading _reading = SensorReading.zero;

  double _threshold = 12;
  int _shakeCount = 0;

  bool _isListening = false;
  bool _isShakeDetected = false;
  bool _sensorAvailable = true;
  bool _isDisposed = false;

  String? _errorMessage;

  Timer? _shakeStatusTimer;

  DateTime _lastShakeTime =
      DateTime.fromMillisecondsSinceEpoch(0);

  DateTime _lastUiUpdate =
      DateTime.fromMillisecondsSinceEpoch(0);

  SensorReading get reading => _reading;

  double get threshold => _threshold;

  int get shakeCount => _shakeCount;

  bool get isListening => _isListening;

  bool get isShakeDetected => _isShakeDetected;

  bool get sensorAvailable => _sensorAvailable;

  String? get errorMessage => _errorMessage;

  double get strengthProgress {
    final double maximum = _threshold * 1.5;

    return (_reading.strength / maximum)
        .clamp(0.0, 1.0)
        .toDouble();
  }

  Future<void> start() async {
    if (_isListening || _isDisposed) {
      return;
    }

    _isListening = true;
    _sensorAvailable = true;
    _errorMessage = null;

    _notify();

    try {
      await _accelerometerService.start(
        onData: _handleSensorReading,
        onError: _handleSensorError,
      );
    } catch (error) {
      _handleSensorError(error);
    }
  }

  Future<void> stop() async {
    _shakeStatusTimer?.cancel();

    await _accelerometerService.stop();

    if (_isDisposed) {
      return;
    }

    _isListening = false;
    _isShakeDetected = false;
    _reading = SensorReading.zero;

    _notify();
  }

  Future<void> toggle() async {
    if (_isListening) {
      await stop();
      return;
    }

    await start();
  }

  void setThreshold(double value) {
    _threshold = value.clamp(6.0, 24.0).toDouble();

    _notify();
  }

  void resetCounter() {
    _shakeCount = 0;

    _notify();
  }

  void _handleSensorReading(SensorReading reading) {
    if (_isDisposed || !_isListening) {
      return;
    }

    final DateTime now = DateTime.now();

    final bool cooldownFinished =
        now.difference(_lastShakeTime) >=
            AppDurations.shakeCooldown;

    final bool shakeDetected =
        reading.strength >= _threshold &&
            cooldownFinished;

    final bool shouldUpdateUi =
        now.difference(_lastUiUpdate) >=
            AppDurations.sensorUiUpdate;

    if (!shakeDetected && !shouldUpdateUi) {
      return;
    }

    _lastUiUpdate = now;
    _reading = reading;

    if (shakeDetected) {
      _lastShakeTime = now;
      _isShakeDetected = true;
      _shakeCount++;

      _scheduleShakeStatusReset();
    }

    _notify();
  }

  void _scheduleShakeStatusReset() {
    _shakeStatusTimer?.cancel();

    _shakeStatusTimer = Timer(
      AppDurations.shakeStatus,
      () {
        if (_isDisposed) {
          return;
        }

        _isShakeDetected = false;

        _notify();
      },
    );
  }

  void _handleSensorError(Object error) {
    if (_isDisposed) {
      return;
    }

    _isListening = false;
    _isShakeDetected = false;
    _sensorAvailable = false;

    _errorMessage =
        'Accelerometer tidak tersedia atau gagal dibaca pada perangkat ini.';

    _notify();
  }

  void _notify() {
    if (!_isDisposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _isDisposed = true;

    _shakeStatusTimer?.cancel();

    unawaited(_accelerometerService.dispose());

    super.dispose();
  }
}