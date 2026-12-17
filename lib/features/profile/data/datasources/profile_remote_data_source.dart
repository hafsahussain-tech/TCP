import '../../../../core/errors/app_exception.dart';
import '../models/user_profile_model.dart';

abstract class ProfileRemoteDataSource {
  Future<UserProfileModel?> getProfile();

  Future<UserProfileModel> updateProfile({
    required String fullName,
    required String email,
    required String phoneNumber,
  });
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  @override
  Future<UserProfileModel?> getProfile() async {
    throw const AppException(message: 'Profile backend is not connected yet.');
  }

  @override
  Future<UserProfileModel> updateProfile({
    required String fullName,
    required String email,
    required String phoneNumber,
  }) async {
    throw const AppException(
      message: 'Profile update backend is not connected yet.',
    );
  }
}
