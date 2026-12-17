class AppUser {
  final String id;
  final String fullName;
  final String email;
  final String? role;

  const AppUser({
    required this.id,
    required this.fullName,
    required this.email,
    this.role,
  });
}
