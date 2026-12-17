class EtaAlert {
  final String id;
  final String passengerId;
  final String serviceId;
  final int estimatedArrivalMinutes;
  final String message;
  final DateTime createdAt;

  const EtaAlert({
    required this.id,
    required this.passengerId,
    required this.serviceId,
    required this.estimatedArrivalMinutes,
    required this.message,
    required this.createdAt,
  });
}
