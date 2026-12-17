import '../../domain/entities/passenger_profile.dart';

class PassengerProfileModel extends PassengerProfile {
  const PassengerProfileModel({
    required super.id,
    required super.fullName,
    required super.email,
  });

  factory PassengerProfileModel.fromJson(Map<String, dynamic> json) {
    return PassengerProfileModel(
      id: json['id'] as String,
      fullName: json['full_name'] as String,
      email: json['email'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'full_name': fullName, 'email': email};
  }
}
