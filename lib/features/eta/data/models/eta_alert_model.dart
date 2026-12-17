import '../../domain/entities/eta_alert.dart';

class EtaAlertModel extends EtaAlert {
  const EtaAlertModel({
    required super.id,
    required super.passengerId,
    required super.serviceId,
    required super.estimatedArrivalMinutes,
    required super.message,
    required super.createdAt,
  });

  factory EtaAlertModel.fromJson(Map<String, dynamic> json) {
    return EtaAlertModel(
      id: json['id'] as String,
      passengerId: json['passenger_id'] as String,
      serviceId: json['service_id'] as String,
      estimatedArrivalMinutes: json['estimated_arrival_minutes'] as int,
      message: json['message'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'passenger_id': passengerId,
      'service_id': serviceId,
      'estimated_arrival_minutes': estimatedArrivalMinutes,
      'message': message,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
