import '../../domain/entities/joined_transport_service.dart';

class JoinedTransportServiceModel extends JoinedTransportService {
  const JoinedTransportServiceModel({
    required super.id,
    required super.serviceId,
    required super.vehicleId,
    required super.serviceName,
    required super.joinCode,
    required super.vehicleName,
    required super.driverName,
    required super.serviceStatus,
    required super.joinedAt,
  });

  factory JoinedTransportServiceModel.fromJson(Map<String, dynamic> json) {
    return JoinedTransportServiceModel(
      id: json['id'] as String,
      serviceId: json['service_id'] as String,
      vehicleId: json['vehicle_id'] as String,
      serviceName: json['service_name'] as String,
      joinCode: json['join_code'] as String,
      vehicleName: json['vehicle_name'] as String,
      driverName: json['driver_name'] as String,
      serviceStatus: json['service_status'] as String,
      joinedAt: DateTime.parse(json['joined_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'service_id': serviceId,
      'vehicle_id': vehicleId,
      'service_name': serviceName,
      'join_code': joinCode,
      'vehicle_name': vehicleName,
      'driver_name': driverName,
      'service_status': serviceStatus,
      'joined_at': joinedAt.toIso8601String(),
    };
  }
}