class TransportService {
  final String id;
  final String vehicleId;
  final String serviceName;
  final String joinCode;
  final bool isActive;
  final int passengerCount;

  const TransportService({
    required this.id,
    required this.vehicleId,
    required this.serviceName,
    required this.joinCode,
    this.isActive = true,
    this.passengerCount = 0,
  });
}