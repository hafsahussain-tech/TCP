import '../../domain/entities/transport_service.dart';

class TransportServiceModel extends TransportService {
  const TransportServiceModel({
    required super.id,
    required super.vehicleId,
    required super.serviceName,
    required super.joinCode,
    super.isActive,
    super.passengerCount,
  });

  factory TransportServiceModel.fromJson(Map<String, dynamic> json) {
    final memberships = json['memberships'] as List?;
    return TransportServiceModel(
      id: json['id']?.toString() ?? '',
      vehicleId: json['vehicle_id']?.toString() ?? '',
      serviceName: json['service_name']?.toString() ?? '',
      joinCode: json['join_code']?.toString() ?? '',
      isActive: json['is_active'] as bool? ?? true,
      passengerCount: memberships == null || memberships.isEmpty ? 0 : memberships.first['count'] as int,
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
