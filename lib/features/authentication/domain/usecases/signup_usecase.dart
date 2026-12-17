import '../entities/app_user.dart';
import '../repositories/auth_repository.dart';

class SignupUseCase {
  final AuthRepository repository;

  const SignupUseCase(this.repository);

  Future<AppUser> call({
    required String fullName,
    required String email,
    required String password,
  }) {
    return repository.signup(
      fullName: fullName,
      email: email,
      password: password,
    );
  }
}
