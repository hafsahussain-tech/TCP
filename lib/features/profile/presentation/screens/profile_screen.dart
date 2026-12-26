import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:tcp/app/theme/app_colors.dart';
import 'package:tcp/features/location/data/services/location_permission_service.dart';

class ProfileScreen extends StatefulWidget {
  final Future<void> Function() onLogout;

  const ProfileScreen({super.key, required this.onLogout});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Future<void> _handleLocationPermission() async {
    final permissionService = LocationPermissionServiceImpl();

    LocationAccessStatus status;

    try {
      status = await permissionService.requestAccess();
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to check location permission.')),
      );
      return;
    }

    if (!mounted) return;

    String title;
    String message;
    String? actionLabel;

    switch (status) {
      case LocationAccessStatus.granted:
        title = 'Location Permission Enabled';
        message =
            'TCP has permission to access your location while using the app.';
        break;
      case LocationAccessStatus.denied:
        title = 'Location Permission Needed';
        message =
            'Allow location access so TCP can use location-based features.';
        break;
      case LocationAccessStatus.permanentlyDenied:
        title = 'Permission Blocked';
        message = 'Open app settings and allow location access.';
        actionLabel = 'Open App Settings';
        break;
      case LocationAccessStatus.serviceDisabled:
        title = 'Location Services Off';
        message =
            'Turn on your device location services to use location features.';
        actionLabel = 'Open Location Settings';
        break;
    }

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Close'),
          ),
          if (actionLabel != null)
            TextButton(
              onPressed: () async {
                Navigator.pop(dialogContext);

                if (status == LocationAccessStatus.serviceDisabled) {
                  await permissionService.openLocationSettings();
                } else {
                  await permissionService.openAppSettings();
                }
              },
              child: Text(actionLabel),
            ),
        ],
      ),
    );
  }

  Widget _card(Widget child, {EdgeInsets padding = const EdgeInsets.all(16)}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _sectionLabel(String value) {
    return Padding(
      padding: const EdgeInsets.only(left: 3, bottom: 10),
      child: Text(
        value,
        style: const TextStyle(
          color: AppColors.secondaryText,
          fontSize: 11,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.1,
        ),
      ),
    );
  }

  Widget _detailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 4),
      child: Row(
        children: [
          Icon(icon, color: AppColors.navy, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.secondaryText,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _settingsTile({
    required IconData icon,
    required String title,
    required String subtitle,
    VoidCallback? onTap,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 5),
      leading: Icon(icon, color: AppColors.navy),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right, color: AppColors.secondaryText),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = Supabase.instance.client.auth.currentUser;
    final email = user?.email ?? '';
    final metadata = user?.userMetadata ?? {};

    final metadataName = metadata['full_name']?.toString().trim() ?? '';

    final displayName = metadataName.isNotEmpty
        ? metadataName
        : (email.contains('@') ? email.split('@').first : 'TCP Member');

    final phone = metadata['phone_number']?.toString().trim() ?? '';

    final roleValue = metadata['role']?.toString().trim() ?? '';

    final role = roleValue.isEmpty
        ? 'TCP Member'
        : '${roleValue[0].toUpperCase()}${roleValue.substring(1)}';

    final initial = displayName.isNotEmpty ? displayName[0].toUpperCase() : 'U';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          margin: const EdgeInsets.only(top: 8, bottom: 18),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.lightBlue,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: AppColors.border),
          ),
          child: const Row(
            children: [
              Icon(
                Icons.manage_accounts_rounded,
                color: AppColors.navy,
                size: 30,
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'My Profile',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: AppColors.navy,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Manage your TCP account and personal details',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.secondaryText,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 18),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.navy, Color(0xFF263F65)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(22),
            boxShadow: const [
              BoxShadow(
                color: AppColors.shadow,
                blurRadius: 16,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.16),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.55),
                        width: 2,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        initial,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    right: -2,
                    bottom: -1,
                    child: InkWell(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Profile photo upload requires image storage integration.',
                            ),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(
                          color: AppColors.accent,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.camera_alt_rounded,
                          color: AppColors.navy,
                          size: 15,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      displayName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      email.isEmpty ? 'No email available' : email,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.8),
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 9),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 11,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        role,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        _sectionLabel('ACCOUNT DETAILS'),
        _card(
          Column(
            children: [
              _detailRow(
                Icons.person_outline_rounded,
                'Full name',
                displayName,
              ),
              const Divider(height: 1, color: AppColors.border),
              _detailRow(
                Icons.email_outlined,
                'Email address',
                email.isEmpty ? 'Not available' : email,
              ),
              const Divider(height: 1, color: AppColors.border),
              _detailRow(
                Icons.phone_outlined,
                'Phone number',
                phone.isEmpty ? 'Not added' : phone,
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        ),
        const SizedBox(height: 6),
        _sectionLabel('ACCOUNT SETTINGS'),
        _card(
          Column(
            children: [
              _settingsTile(
                icon: Icons.edit_outlined,
                title: 'Edit Profile',
                subtitle: 'Update your name and phone number',
                onTap: () => context.push('/edit-profile'),
              ),
              const Divider(height: 1, color: AppColors.border),
              _settingsTile(
                icon: Icons.lock_outline_rounded,
                title: 'Change Password',
                subtitle: 'Update your account password',
                onTap: () => context.push('/change-password'),
              ),
              const Divider(height: 1, color: AppColors.border),
              _settingsTile(
                icon: Icons.notifications_none_rounded,
                title: 'Notifications',
                subtitle: 'Manage your notifications',
                onTap: () => context.push('/notifications'),
              ),
              const Divider(height: 1, color: AppColors.border),
              _settingsTile(
                icon: Icons.location_on_outlined,
                title: 'Location Permission',
                subtitle: 'Tap to request or manage location access',
                onTap: _handleLocationPermission,
              ),
              const Divider(height: 1, color: AppColors.border),
              _settingsTile(
                icon: Icons.shield_outlined,
                title: 'Privacy & Security',
                subtitle: 'Keep your account secure',
              ),
              const Divider(height: 1, color: AppColors.border),
              _settingsTile(
                icon: Icons.help_outline_rounded,
                title: 'Help & Support',
                subtitle: 'Get assistance with TCP',
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 7),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          height: 54,
          child: OutlinedButton.icon(
            onPressed: widget.onLogout,
            icon: const Icon(Icons.logout_rounded, color: AppColors.red),
            label: const Text(
              'Log Out',
              style: TextStyle(
                color: AppColors.red,
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
            style: OutlinedButton.styleFrom(
              backgroundColor: Colors.white,
              side: BorderSide(color: AppColors.red.withValues(alpha: 0.35)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
