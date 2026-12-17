import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/profile_remote_data_source.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;

  const ProfileRepositoryImpl({required this.remoteDataSource});

  @override
  Future<UserProfile?> getProfile() {
    return remoteDataSource.getProfile();
  }

  @override
  Future<UserProfile> updateProfile({
    required String fullName,
    required String email,
    required String phoneNumber,
  }) {
    return remoteDataSource.updateProfile(
      fullName: fullName,
      email: email,
      phoneNumber: phoneNumber,
    );
  }
}
