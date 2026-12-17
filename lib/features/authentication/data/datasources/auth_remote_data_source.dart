import '../../../../core/errors/app_exception.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login({required String email, required String password});

  Future<UserModel> signup({
    required String fullName,
    required String email,
    required String password,
  });

  Future<void> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    throw const AppException(
      message: 'Authentication backend is not connected yet.',
    );
  }

  @override
  Future<UserModel> signup({
    required String fullName,
    required String email,
    required String password,
  }) async {
    throw const AppException(
      message: 'Authentication backend is not connected yet.',
    );
  }

  @override
  Future<void> logout() async {
    throw const AppException(
      message: 'Authentication backend is not connected yet.',
    );
  }
}
