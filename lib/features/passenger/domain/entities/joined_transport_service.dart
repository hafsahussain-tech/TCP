class JoinedTransportService {
  final String id;
  final String serviceId;
  final String vehicleId;
  final String serviceName;
  final String joinCode;
  final String vehicleName;
  final String driverName;
  final String serviceStatus;
  final DateTime joinedAt;

  const JoinedTransportService({
    required this.id,
    required this.serviceId,
    required this.vehicleId,
    required this.serviceName,
    required this.joinCode,
    required this.vehicleName,
    required this.driverName,
    required this.serviceStatus,
    required this.joinedAt,
  });
}