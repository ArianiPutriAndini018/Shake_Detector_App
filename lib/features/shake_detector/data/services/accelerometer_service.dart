import 'dart:async';
import 'dart:math' as math;

import 'package:sensors_plus/sensors_plus.dart';

import '../models/sensor_reading.dart';

class AccelerometerService {
  StreamSubscription<UserAccelerometerEvent>? _subscription;

  bool get isRunning => _subscription != null;

  Future<void> start({
    required void Function(SensorReading reading) onData,
    required void Function(Object error) onError,
  }) async {
    await stop();

    _subscription = userAccelerometerEventStream(
      samplingPeriod: SensorInterval.gameInterval,
    ).listen(
      (UserAccelerometerEvent event) {
        final double strength = math.sqrt(
          (event.x * event.x) +
              (event.y * event.y) +
              (event.z * event.z),
        );

        onData(
          SensorReading(
            x: event.x,
            y: event.y,
            z: event.z,
            strength: strength,
          ),
        );
      },
      onError: (Object error) {
        onError(error);
      },
      cancelOnError: true,
      onDone: () {
        _subscription = null;
      },
    );
  }

  Future<void> stop() async {
    final StreamSubscription<UserAccelerometerEvent>?
        currentSubscription = _subscription;

    _subscription = null;

    await currentSubscription?.cancel();
  }

  Future<void> dispose() async {
    await stop();
  }
}