class VehicleData {
  final String vehicleNumber;
  final String speed;
  final String timestamp;
  final String location;
  final String distanceToday;
  final String stoppedTime;
  final double fastTagBalance;

  VehicleData({
    required this.vehicleNumber,
    required this.speed,
    required this.timestamp,
    required this.location,
    required this.distanceToday,
    required this.stoppedTime,
    required this.fastTagBalance,
  });

  factory VehicleData.fromFirestore(Map<String, dynamic> data) {
    return VehicleData(
      vehicleNumber: data['vehicleNumber'] ?? '',
      speed: data['speed'] ?? '',
      timestamp: data['timestamp'] ?? '',
      location: data['location'] ?? '',
      distanceToday: data['distanceToday'] ?? '',
      stoppedTime: data['stoppedTime'] ?? '',
      fastTagBalance: (data['fastTagBalance'] ?? 0.0).toDouble(),
    );
  }
}