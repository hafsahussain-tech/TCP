import '../entities/user_profile.dart';
import '../repositories/profile_repository.dart';

class UpdateProfileUseCase {
  final ProfileRepository repository;

  const UpdateProfileUseCase(this.repository);

  Future<UserProfile> call({
    required String fullName,
    required String email,
    required String phoneNumber,
  }) {
    return repository.updateProfile(
      fullName: fullName,
      email: email,
      phoneNumber: phoneNumber,
    );
  }
}
