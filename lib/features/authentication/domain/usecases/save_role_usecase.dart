import '../repositories/auth_repository.dart';

class SaveRoleUseCase {
  final AuthRepository repository;

  const SaveRoleUseCase(this.repository);

  Future<void> call(String role) => repository.saveRole(role);
}
