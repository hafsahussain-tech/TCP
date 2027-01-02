import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/errors/app_exception.dart';
import '../models/user_model.dart';
import '../../../notifications/data/datasources/push_registration_service.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login({required String email, required String password});

  Future<UserModel> signup({
    required String fullName,
    required String email,
    required String password,
  });

  Future<void> logout();
  Future<UserModel?> getCurrentUser();
  Future<void> saveRole(String role);
  Future<void> sendPasswordReset(String email);
  Future<void> updatePassword(String newPassword);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final SupabaseClient client;

  const AuthRemoteDataSourceImpl(this.client);

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await client.auth.signInWithPassword(
        email: email.trim(),
        password: password,
      );
      final user = response.user;
      if (user == null) {
        throw const AppException(message: 'Login failed. Please try again.');
      }
      return await _loadUser(user);
    } on AuthException catch (e) {
      throw AppException(message: _friendlyMessage(e), code: e.code);
    } on PostgrestException catch (e) {
      throw AppException(message: e.message, code: e.code);
    }
  }

  @override
  Future<UserModel> signup({
    required String fullName,
    required String email,
    required String password,
  }) async {
    try {
      final response = await client.auth.signUp(
        email: email.trim(),
        password: password,
        data: {'full_name': fullName.trim()},
      );
      final user = response.user;
      if (user == null) {
        throw const AppException(message: 'Signup failed. Please try again.');
      }
      return UserModel(
        id: user.id,
        fullName: fullName.trim(),
        email: email.trim(),
      );
    } on AuthException catch (e) {
      throw AppException(message: _friendlyMessage(e), code: e.code);
    }
  }

  @override
  Future<void> logout() async {
    await PushRegistrationService.remove();
    await client.auth.signOut();
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    final user = client.auth.currentUser;
    if (user == null) return null;
    return _loadUser(user);
  }

  @override
  Future<void> saveRole(String role) async {
    final user = client.auth.currentUser;
    if (user == null) {
      throw const AppException(message: 'Please log in again.');
    }
    try {
      final rows = await client
          .from('profiles')
          .update({'role': role})
          .eq('id', user.id)
          .select();
      if (rows.isEmpty) {
        throw const AppException(
          message: 'Profile not found. Check the profiles table and policies.',
        );
      }
    } on PostgrestException catch (e) {
      throw AppException(message: e.message, code: e.code);
    }
  }

  @override
  Future<void> sendPasswordReset(String email) async {
    try {
      await client.auth.resetPasswordForEmail(
        email.trim(),
        redirectTo: 'tcp://auth/reset-password',
      );
    } on AuthException catch (e) {
      throw AppException(message: _friendlyMessage(e), code: e.code);
    }
  }

  @override
  Future<void> updatePassword(String newPassword) async {
    if (client.auth.currentSession == null) {
      throw const AppException(
        message: 'This reset link is invalid or has expired. Please request a new one.',
      );
    }
    try {
      await client.auth.updateUser(UserAttributes(password: newPassword));
    } on AuthException catch (e) {
      throw AppException(message: _friendlyMessage(e), code: e.code);
    }
  }

  Future<UserModel> _loadUser(User user) async {
    final row = await client
        .from('profiles')
        .select('full_name, email, role')
        .eq('id', user.id)
        .maybeSingle();

    return UserModel(
      id: user.id,
      fullName:
          row?['full_name']?.toString() ??
          user.userMetadata?['full_name']?.toString() ??
          '',
      email: row?['email']?.toString() ?? user.email ?? '',
      role: row?['role']?.toString(),
    );
  }

  String _friendlyMessage(AuthException e) {
    switch (e.code) {
      case 'invalid_credentials':
        return 'Email or password is incorrect.';
      case 'email_not_confirmed':
        return 'Please confirm your email first.';
      case 'user_already_exists':
        return 'This email is already registered. Please log in.';
      case 'weak_password':
        return 'Password is too weak. Use at least 8 characters.';
      case 'over_email_send_rate_limit':
        return 'Too many emails sent. Please wait a few minutes.';
      case 'same_password':
        return 'New password must be different from the old one.';
      default:
        return e.message;
    }
  }
}
