import '../../domain/entities/vehicle.dart';

class VehicleModel extends Vehicle {
  const VehicleModel({
    required super.id,
    required super.driverId,
    required super.vehicleName,
    required super.vehicleType,
    required super.registrationNumber,
  });

  factory VehicleModel.fromJson(Map<String, dynamic> json) {
    return VehicleModel(
      id: json['id']?.toString() ?? '',
      driverId: json['driver_id']?.toString() ?? '',
      vehicleName: json['vehicle_name']?.toString() ?? '',
      vehicleType: json['vehicle_type']?.toString() ?? '',
      registrationNumber: json['registration_number']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'driver_id': driverId,
      'vehicle_name': vehicleName,
      'vehicle_type': vehicleType,
      'registration_number': registrationNumber,
    };
  }
}
