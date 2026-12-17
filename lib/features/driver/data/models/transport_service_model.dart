import '../../domain/entities/transport_service.dart';

class TransportServiceModel extends TransportService {
  const TransportServiceModel({
    required super.id,
    required super.vehicleId,
    required super.serviceName,
    required super.joinCode,
    super.isActive,
  });

  factory TransportServiceModel.fromJson(Map<String, dynamic> json) {
    return TransportServiceModel(
      id: json['id']?.toString() ?? '',
      vehicleId: json['vehicle_id']?.toString() ?? '',
      serviceName: json['service_name']?.toString() ?? '',
      joinCode: json['join_code']?.toString() ?? '',
      isActive: json['is_active'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'vehicle_id': vehicleId,
      'service_name': serviceName,
      'join_code': joinCode,
      'is_active': isActive,
    };
  }
}
