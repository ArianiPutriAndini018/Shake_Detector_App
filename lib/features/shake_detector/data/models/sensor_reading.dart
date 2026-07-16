class SensorReading {
  const SensorReading({
    required this.x,
    required this.y,
    required this.z,
    required this.strength,
  });

  final double x;
  final double y;
  final double z;
  final double strength;

  static const SensorReading zero = SensorReading(
    x: 0,
    y: 0,
    z: 0,
    strength: 0,
  );
}