import '../../domain/entities/app_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  const AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<AppUser> login({required String email, required String password}) {
    return remoteDataSource.login(email: email, password: password);
  }

  @override
  Future<AppUser> signup({
    required String fullName,
    required String email,
    required String password,
  }) {
    return remoteDataSource.signup(
      fullName: fullName,
      email: email,
      password: password,
    );
  }

  @override
  Future<void> logout() => remoteDataSource.logout();

  @override
  Future<AppUser?> getCurrentUser() => remoteDataSource.getCurrentUser();

  @override
  Future<void> saveRole(String role) => remoteDataSource.saveRole(role);

  @override
  Future<void> sendPasswordReset(String email) =>
      remoteDataSource.sendPasswordReset(email);

  @override
  Future<void> updatePassword(String newPassword) =>
      remoteDataSource.updatePassword(newPassword);
}
