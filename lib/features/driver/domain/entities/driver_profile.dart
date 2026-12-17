class DriverProfile {
  final String id;
  final String fullName;
  final String email;
  final String? phone;

  const DriverProfile({
    required this.id,
    required this.fullName,
    required this.email,
    this.phone,
  });
}
