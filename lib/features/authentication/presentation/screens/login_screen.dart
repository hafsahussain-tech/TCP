import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/utils/app_validators.dart';
import '../providers/auth_providers.dart';
import '../utils/auth_navigation.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _isLoading = false;
  bool _rememberMe = false;
  bool _hasSavedCredentials = false;
  String? _savedEmail;

  static const FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  @override
  void initState() {
    super.initState();
    _loadSavedCredentials();
  }

  Future<void> _loadSavedCredentials() async {
    try {
      final email = await _secureStorage.read(key: 'saved_login_email');
      final password = await _secureStorage.read(key: 'saved_login_password');

      if (!mounted) return;

      final hasCredentials =
          email != null &&
          email.isNotEmpty &&
          password != null &&
          password.isNotEmpty;

      setState(() {
        _savedEmail = hasCredentials ? email : null;
        _hasSavedCredentials = hasCredentials;
        _rememberMe = hasCredentials;
      });
    } catch (_) {
      // Saved credentials are optional.
    }
  }

  Future<void> _saveSavedCredentials() async {
    if (_rememberMe) {
      await _secureStorage.write(
        key: 'saved_login_email',
        value: _emailController.text.trim(),
      );
      await _secureStorage.write(
        key: 'saved_login_password',
        value: _passwordController.text,
      );

      if (!mounted) return;

      setState(() {
        _savedEmail = _emailController.text.trim();
        _hasSavedCredentials = true;
      });
    } else {
      await _clearSavedCredentials();
    }
  }

  Future<void> _clearSavedCredentials() async {
    await _secureStorage.delete(key: 'saved_login_email');
    await _secureStorage.delete(key: 'saved_login_password');

    if (!mounted) return;

    setState(() {
      _savedEmail = null;
      _hasSavedCredentials = false;
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _login() async {
    if (_isLoading) return;
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    try {
      final user = await ref
          .read(loginUseCaseProvider)
          .call(
            email: _emailController.text.trim(),
            password: _passwordController.text,
          );
      try {
        await _saveSavedCredentials();
      } catch (_) {
        // Do not interrupt successful authentication.
      }

      if (!mounted) return;
      context.go(homeRouteFor(user));
    } on AppException catch (e) {
      _showError(e.message);
    } catch (_) {
      _showError('Something went wrong. Check your internet and try again.');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.paleBlue,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: -75,
              left: -55,
              child: Container(
                width: 190,
                height: 190,
                decoration: BoxDecoration(
                  color: AppColors.lightBlue.withValues(alpha: 0.85),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              right: -70,
              bottom: 35,
              child: Container(
                width: 210,
                height: 210,
                decoration: BoxDecoration(
                  color: AppColors.lightBlue.withValues(alpha: 0.65),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 24,
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Form(
                    key: _formKey,
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(color: AppColors.border),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.navy.withValues(alpha: 0.09),
                            blurRadius: 28,
                            offset: const Offset(0, 12),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Center(
                            child: Container(
                              width: 66,
                              height: 66,
                              decoration: BoxDecoration(
                                color: AppColors.lightBlue,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColors.blue.withValues(alpha: 0.18),
                                ),
                              ),
                              child: const Icon(
                                Icons.directions_car_filled_rounded,
                                color: AppColors.navy,
                                size: 34,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Center(
                            child: Text(
                              'TCP',
                              style: TextStyle(
                                color: AppColors.navy,
                                fontSize: 27,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ),
                          const SizedBox(height: 22),
                          const Text(
                            'Welcome Back!',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppColors.darkNavy,
                              fontSize: 25,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Login to continue',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppColors.secondaryText,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 26),
                          if (_hasSavedCredentials) ...[
                            InkWell(
                              borderRadius: BorderRadius.circular(16),
                              onTap: () async {
                                try {
                                  final email = await _secureStorage.read(
                                    key: 'saved_login_email',
                                  );
                                  final password = await _secureStorage.read(
                                    key: 'saved_login_password',
                                  );
                                  if (!mounted) return;
                                  if (email == null ||
                                      email.isEmpty ||
                                      password == null ||
                                      password.isEmpty) {
                                    await _clearSavedCredentials();
                                    return;
                                  }
                                  setState(() {
                                    _emailController.text = email;
                                    _passwordController.text = password;
                                    _rememberMe = true;
                                  });
                                } catch (_) {
                                  _showError(
                                    'Unable to load saved credentials.',
                                  );
                                }
                              },
                              child: Container(
                                margin: const EdgeInsets.only(bottom: 18),
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: AppColors.paleBlue,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(color: AppColors.border),
                                ),
                                child: Row(
                                  children: [
                                    const CircleAvatar(
                                      backgroundColor: AppColors.navy,
                                      child: Icon(
                                        Icons.person_rounded,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            'Continue with saved account',
                                            style: TextStyle(
                                              color: AppColors.navy,
                                              fontWeight: FontWeight.w700,
                                              fontSize: 13,
                                            ),
                                          ),
                                          const SizedBox(height: 3),
                                          Text(
                                            _savedEmail ?? '',
                                            style: const TextStyle(
                                              color: AppColors.secondaryText,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const Icon(
                                      Icons.chevron_right_rounded,
                                      color: AppColors.navy,
                                      size: 22,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                          const Text(
                            'Email Address',
                            style: TextStyle(
                              color: AppColors.text,
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextFormField(
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            validator: AppValidators.email,
                            decoration: InputDecoration(
                              hintText: 'Email Address',
                              prefixIcon: const Icon(
                                Icons.mail_outline_rounded,
                              ),
                              filled: true,
                              fillColor: AppColors.paleBlue,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 17,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: const BorderSide(
                                  color: AppColors.border,
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: const BorderSide(
                                  color: AppColors.border,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: const BorderSide(
                                  color: AppColors.blue,
                                  width: 1.5,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Password',
                            style: TextStyle(
                              color: AppColors.text,
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextFormField(
                            controller: _passwordController,
                            obscureText: _obscurePassword,
                            validator: (v) => AppValidators.requiredField(
                              v,
                              fieldName: 'Password',
                            ),
                            decoration: InputDecoration(
                              hintText: 'Password',
                              prefixIcon: const Icon(
                                Icons.lock_outline_rounded,
                              ),
                              suffixIcon: IconButton(
                                onPressed: () => setState(
                                  () => _obscurePassword = !_obscurePassword,
                                ),
                                icon: Icon(
                                  _obscurePassword
                                      ? Icons.visibility_off_outlined
                                      : Icons.visibility_outlined,
                                ),
                              ),
                              filled: true,
                              fillColor: AppColors.paleBlue,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 17,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: const BorderSide(
                                  color: AppColors.border,
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: const BorderSide(
                                  color: AppColors.border,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: const BorderSide(
                                  color: AppColors.blue,
                                  width: 1.5,
                                ),
                              ),
                            ),
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: Material(
                                  color: Colors.transparent,
                                  child: CheckboxListTile(
                                    value: _rememberMe,
                                    onChanged: (value) async {
                                      final shouldRemember = value ?? false;
                                      if (!shouldRemember) {
                                        try {
                                          await _clearSavedCredentials();
                                        } catch (_) {}
                                      }
                                      if (!mounted) return;
                                      setState(
                                        () => _rememberMe = shouldRemember,
                                      );
                                    },
                                    title: const Text(
                                      'Remember me',
                                      style: TextStyle(
                                        color: AppColors.text,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    controlAffinity:
                                        ListTileControlAffinity.leading,
                                    contentPadding: EdgeInsets.zero,
                                    dense: true,
                                    activeColor: AppColors.blue,
                                    visualDensity: VisualDensity.compact,
                                  ),
                                ),
                              ),
                              TextButton(
                                onPressed: () => context.go('/forgot-password'),
                                child: const Text(
                                  'Forgot password?',
                                  style: TextStyle(
                                    color: AppColors.blue,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            height: 54,
                            child: ElevatedButton(
                              onPressed: _isLoading ? null : _login,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.navy,
                                foregroundColor: AppColors.white,
                                elevation: 3,
                                shadowColor: AppColors.navy.withValues(
                                  alpha: 0.22,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(17),
                                ),
                              ),
                              child: _isLoading
                                  ? const SizedBox(
                                      width: 22,
                                      height: 22,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    )
                                  : const Text(
                                      'Login',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                            ),
                          ),
                          const SizedBox(height: 22),
                          Center(
                            child: Wrap(
                              alignment: WrapAlignment.center,
                              children: [
                                const Text(
                                  "Don't have an account? ",
                                  style: TextStyle(
                                    color: AppColors.secondaryText,
                                    fontSize: 13,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () => context.go('/signup'),
                                  child: const Text(
                                    'Sign Up',
                                    style: TextStyle(
                                      color: AppColors.blue,
                                      fontWeight: FontWeight.w800,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
