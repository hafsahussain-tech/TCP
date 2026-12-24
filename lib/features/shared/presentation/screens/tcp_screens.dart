import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:tcp/app/theme/app_colors.dart';
import 'package:tcp/features/shared/domain/models/tcp_screen_data.dart';
import 'package:tcp/features/driver/presentation/screens/driver_home_screen.dart';
import 'package:tcp/features/driver/presentation/screens/vehicle_list_screen.dart';
import 'package:tcp/features/driver/presentation/screens/services_list_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tcp/features/authentication/presentation/providers/auth_providers.dart';

class TcpFeatureScreen extends StatefulWidget {
  final TcpScreenData data;
  const TcpFeatureScreen({super.key, required this.data});

  @override
  State<TcpFeatureScreen> createState() => _TcpFeatureScreenState();
}

class _TcpFeatureScreenState extends State<TcpFeatureScreen> {
  static const Color bg = AppColors.paleBlue;
  static const Color green = AppColors.navy;
  static const Color mint = AppColors.lightBlue;
  static const Color pale = AppColors.lightBlue;
  static const Color text = AppColors.text;
  static const Color muted = AppColors.secondaryText;
  static const Color border = AppColors.border;
  static const Color red = AppColors.red;
  static const Color amber = AppColors.amber;

  int selectedEta = 10;
  bool etaEnabled = true;
  bool pushEnabled = true;
  bool soundEnabled = true;
  bool vibrationEnabled = false;
  bool morningEnabled = true;
  bool eveningEnabled = false;

  TcpScreenData get data => widget.data;
  String get path => data.path;

  Future<void> logout() async {
    final shouldLogout = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          title: const Text(
            'Log Out?',
            style: TextStyle(fontWeight: FontWeight.w800, color: text),
          ),
          content: const Text(
            'Are you sure you want to log out of your account?',
            style: TextStyle(color: muted, height: 1.5),
          ),
          actionsPadding: const EdgeInsets.fromLTRB(20, 0, 20, 18),
          actions: [
            OutlinedButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('No'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: red,
                foregroundColor: Colors.white,
              ),
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Yes, Log Out'),
            ),
          ],
        );
      },
    );

    if (shouldLogout != true || !mounted) return;

    try {
      await ProviderScope.containerOf(context)
          .read(logoutUseCaseProvider)
          .call();

      if (!mounted) return;
      context.go('/login');
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to log out. Please try again.')),
      );
    }
  }

  void go(String route) {
    if (route.isNotEmpty) context.go(route);
  }

  void back() {
    if (context.canPop()) {
      context.pop();
      return;
    }

    if (path == '/role-selection') {
      context.go('/login');
      return;
    }

    final passenger =
        path.startsWith('/passenger') ||
        path == '/joined-services' ||
        path == '/access-denied';

    context.go(passenger ? '/passenger-home' : '/driver-home');
  }

  Widget card(
    Widget child, {
    Color color = Colors.white,
    EdgeInsets padding = const EdgeInsets.all(16),
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 13),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: border),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 15,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: color,
        borderRadius: BorderRadius.circular(19),
        clipBehavior: Clip.antiAlias,
        child: Padding(padding: padding, child: child),
      ),
    );
  }

  Widget heading(String title, {String? subtitle, String? status}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 8, bottom: 16),
      padding: const EdgeInsets.fromLTRB(15, 15, 15, 15),
      decoration: BoxDecoration(
        color: AppColors.lightBlue,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.border.withValues(alpha: 0.75)),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 15,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          InkWell(
            onTap: back,
            borderRadius: BorderRadius.circular(30),
            child: Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_back_rounded,
                color: AppColors.navy,
                size: 21,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: AppColors.navy,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 5),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.secondaryText,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (status != null) ...[const SizedBox(width: 6), statusPill(status)],
        ],
      ),
    );
  }

  Widget statusPill(String value) {
    final v = value.toUpperCase();
    final Color c = v.contains('LIVE')
        ? green
        : v.contains('PAUSED')
        ? amber
        : muted;
    final Color fill = v.contains('LIVE')
        ? mint
        : v.contains('PAUSED')
        ? AppColors.warningBackground
        : AppColors.neutralBackground;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.circle, size: 7, color: c),
          const SizedBox(width: 5),
          Text(
            value.toUpperCase(),
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w800,
              color: c,
            ),
          ),
        ],
      ),
    );
  }

  Widget sectionTitle(String title, {String? action, String? route}) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 12),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: text,
              ),
            ),
          ),
          if (action != null)
            TextButton(
              onPressed: () => go(route ?? ''),
              child: Text(
                action,
                style: const TextStyle(
                  color: green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget primaryButton(String label, String route, {Color color = green}) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        onPressed: () => go(route),
        child: Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
      ),
    );
  }

  Widget secondaryButton(String label, String route) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          foregroundColor: green,
          side: const BorderSide(color: AppColors.successBorder),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        onPressed: () => go(route),
        child: Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
      ),
    );
  }

  Widget field(
    String label, {
    String? hint,
    String? initial,
    bool obscure = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: text,
            ),
          ),
          const SizedBox(height: 7),
          TextField(
            obscureText: obscure,
            decoration: InputDecoration(
              hintText: hint ?? 'Enter ${label.toLowerCase()}',
              hintStyle: const TextStyle(fontSize: 13, color: muted),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 15,
                vertical: 16,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(13),
                borderSide: const BorderSide(color: border),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(13),
                borderSide: const BorderSide(color: border),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(13),
                borderSide: const BorderSide(color: green, width: 1.5),
              ),
            ),
            controller: initial == null
                ? null
                : TextEditingController(text: initial),
          ),
        ],
      ),
    );
  }

  Widget infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(color: muted, fontSize: 13),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: text,
              fontWeight: FontWeight.w700,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget vehicleCard() {
    return card(
      Row(
        children: [
          Container(
            height: 54,
            width: 54,
            decoration: BoxDecoration(
              color: mint,
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Icon(
              Icons.directions_bus_outlined,
              color: green,
              size: 28,
            ),
          ),
          const SizedBox(width: 13),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'MY VEHICLE',
                  style: TextStyle(
                    fontSize: 10,
                    color: muted,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Toyota Hiace',
                  style: TextStyle(
                    fontSize: 16,
                    color: text,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  'ABC-123 ÃƒÆ’Ã†â€™ÃƒÂ¢Ã¢â€šÂ¬Ã…Â¡ÃƒÆ’Ã¢â‚¬Å¡Ãƒâ€šÃ‚Â· White Van',
                  style: TextStyle(fontSize: 12, color: muted),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: muted),
        ],
      ),
    );
  }

  Widget serviceCard(
    String name,
    String code,
    String status,
    String passengers, {
    String? action,
    String? route,
  }) {
    return card(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  name,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: text,
                  ),
                ),
              ),
              statusPill(status),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: mint,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Code: $code',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: green,
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  passengers,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.end,
                  style: const TextStyle(fontSize: 11, color: muted),
                ),
              ),
            ],
          ),
          if (action != null) ...[
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: () => go(route ?? '/service-details'),
                child: Text(
                  action,
                  style: const TextStyle(
                    color: green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget mapPreview({bool pickup = false}) {
    return Container(
      height: 300,
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.successSurface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 45,
            top: 0,
            bottom: 0,
            child: Container(width: 18, color: Colors.white),
          ),
          Positioned(
            right: 75,
            top: 0,
            bottom: 0,
            child: Container(width: 14, color: Colors.white),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: 70,
            child: Container(height: 17, color: Colors.white),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: 190,
            child: Container(height: 15, color: Colors.white),
          ),
          Positioned(
            left: 90,
            top: 100,
            child: Container(
              width: 85,
              height: 65,
              decoration: BoxDecoration(
                color: AppColors.successSurfaceStrong,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          Positioned(
            right: 15,
            top: 110,
            child: Container(
              width: 45,
              height: 65,
              decoration: BoxDecoration(
                color: AppColors.successSurfaceStrong,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          Positioned(
            left: 75,
            top: 190,
            child: Container(width: 150, height: 5, color: green),
          ),
          Positioned(
            left: 220,
            top: 135,
            child: Container(width: 5, height: 60, color: green),
          ),
          Positioned(
            left: 55,
            top: 175,
            child: const Icon(Icons.circle, size: 35, color: green),
          ),
          Positioned(
            left: 207,
            top: 112,
            child: const Icon(Icons.location_on, size: 38, color: green),
          ),
          Positioned(right: 14, top: 14, child: statusPill('LIVE')),
          if (pickup)
            Positioned(
              top: 14,
              left: 14,
              right: 65,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    icon: Icon(Icons.search, size: 18, color: green),
                    hintText: 'Search a stop or area',
                    border: InputBorder.none,
                    isDense: true,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget bottomNav() {
    final passenger =
        path.startsWith('/passenger') ||
        path == '/joined-services' ||
        path == '/access-denied';
    final items = passenger
        ? [
            ('Home', Icons.home_outlined, '/passenger-home'),
            ('Services', Icons.list_alt, '/joined-services'),
            ('Live Map', Icons.location_on_outlined, '/passenger-live-map'),
            ('Profile', Icons.person_outline, '/profile-settings'),
          ]
        : [
            ('Home', Icons.home_outlined, '/driver-home'),
            ('Vehicle', Icons.directions_bus_outlined, '/my-vehicles'),
            ('Services', Icons.list_alt, '/my-services'),
            ('Profile', Icons.person_outline, '/profile-settings'),
          ];

    return Container(
      padding: const EdgeInsets.fromLTRB(8, 9, 8, 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadowStrong,
            blurRadius: 15,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        children: items.map((item) {
          final active = path == item.$3;
          return Expanded(
            child: InkWell(
              onTap: () => go(item.$3),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: active ? mint : Colors.transparent,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Center(
                  child: Icon(item.$2, color: active ? green : muted, size: 24),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget driverHome({bool offline = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Good morning',
          style: TextStyle(color: muted, fontSize: 12),
        ),
        const Text(
          'Driver Dashboard',
          style: TextStyle(
            color: text,
            fontSize: 23,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 18),
        vehicleCard(),
        card(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Location sharing',
                      style: TextStyle(
                        color: green,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  statusPill(offline ? 'OFFLINE' : 'LIVE'),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                offline
                    ? 'Not sharing. Start sharing so passengers can track you.'
                    : 'Sharing live to 2 services. Passengers can see you now.',
                style: const TextStyle(fontSize: 12, color: text, height: 1.5),
              ),
              const SizedBox(height: 14),
              primaryButton(
                offline ? 'Start Sharing Location' : 'Stop Sharing',
                offline ? '/driver-live-tracking' : '/stop-sharing',
                color: offline ? green : AppColors.red,
              ),
            ],
          ),
          color: mint,
        ),
        sectionTitle(
          'Active Services',
          action: 'See all',
          route: '/my-services',
        ),
        serviceCard(
          'Morning Route',
          'TCP-7K2M',
          offline ? 'OFFLINE' : 'LIVE',
          '12 passengers',
          action: offline ? null : 'Pause',
          route: '/pause-service',
        ),
        serviceCard(
          'Evening Route',
          'TCP-9Q4X',
          offline ? 'OFFLINE' : 'PAUSED',
          '8 passengers',
          action: 'View Details',
          route: '/service-details',
        ),
      ],
    );
  }

  Widget passengerHome() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),

        // Welcome header
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Good morning,',
                    style: TextStyle(
                      color: muted,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Your Rides',
                    style: TextStyle(
                      fontSize: 25,
                      color: text,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.5,
                    ),
                  ),
                ],
              ),
            ),
            Material(
              color: Colors.white,
              shape: const CircleBorder(),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: () => go('/notifications'),
                child: const Padding(
                  padding: EdgeInsets.all(12),
                  child: Icon(
                    Icons.notifications_none_rounded,
                    color: green,
                    size: 23,
                  ),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 22),

        // Next arrival card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.navy, Color(0xFF244D80)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(23),
            boxShadow: const [
              BoxShadow(
                color: AppColors.shadowStrong,
                blurRadius: 18,
                offset: Offset(0, 7),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'NEXT ARRIVAL',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.circle, color: Color(0xFF55E0C0), size: 7),
                        SizedBox(width: 6),
                        Text(
                          'LIVE',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              const Text(
                'Morning Route',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              const Text(
                'Your driver is on the way',
                style: TextStyle(color: Colors.white70, fontSize: 12),
              ),
              const SizedBox(height: 14),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text(
                    '~8',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 48,
                      height: 1,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(left: 7, bottom: 7),
                    child: Text(
                      'MINUTES',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.directions_bus_rounded,
                    size: 48,
                    color: Colors.white.withValues(alpha: 0.85),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                'Estimated arrival ÃƒÆ’Ã¢â‚¬Å¡Ãƒâ€šÃ‚Â· Time may change',
                style: TextStyle(color: Colors.white70, fontSize: 11),
              ),
              const SizedBox(height: 19),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  onPressed: () => go('/passenger-live-map'),
                  icon: const Icon(Icons.location_on_outlined, size: 19),
                  label: const Text(
                    'View Live Location',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.navy,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(13),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        // Pickup point
        card(
          Row(
            children: [
              Container(
                height: 46,
                width: 46,
                decoration: BoxDecoration(
                  color: mint,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.location_on_outlined,
                  color: green,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'YOUR PICKUP POINT',
                      style: TextStyle(
                        color: muted,
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.8,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Block 7 Bus Stop',
                      style: TextStyle(
                        color: text,
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => go('/pickup-point'),
                icon: const Icon(Icons.edit_outlined, color: green, size: 20),
                tooltip: 'Change pickup point',
              ),
            ],
          ),
        ),

        // Join service
        InkWell(
          onTap: () => go('/join-service'),
          borderRadius: BorderRadius.circular(18),
          child: Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 22),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: border),
            ),
            child: const Row(
              children: [
                CircleAvatar(
                  radius: 21,
                  backgroundColor: mint,
                  child: Icon(Icons.add_rounded, color: green),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Join a New Service',
                        style: TextStyle(
                          color: text,
                          fontWeight: FontWeight.w800,
                          fontSize: 13,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Enter a service code to join',
                        style: TextStyle(color: muted, fontSize: 11),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right, color: muted),
              ],
            ),
          ),
        ),

        // Joined services heading
        sectionTitle(
          'Joined Services',
          action: 'See all',
          route: '/joined-services',
        ),

        // Morning service
        card(
          InkWell(
            onTap: () => go('/passenger-service-details'),
            borderRadius: BorderRadius.circular(12),
            child: Row(
              children: [
                Container(
                  width: 43,
                  height: 43,
                  decoration: BoxDecoration(
                    color: mint,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: const Icon(
                    Icons.directions_bus_outlined,
                    color: green,
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Morning Route',
                        style: TextStyle(
                          color: text,
                          fontWeight: FontWeight.w800,
                          fontSize: 14,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Toyota Hiace ÃƒÆ’Ã¢â‚¬Å¡Ãƒâ€šÃ‚Â· ETA ~8 min',
                        style: TextStyle(color: muted, fontSize: 11),
                      ),
                    ],
                  ),
                ),
                statusPill('LIVE'),
                const SizedBox(width: 4),
                const Icon(Icons.chevron_right, color: muted, size: 19),
              ],
            ),
          ),
        ),

        // Evening service
        card(
          InkWell(
            onTap: () => go('/passenger-service-details'),
            borderRadius: BorderRadius.circular(12),
            child: Row(
              children: [
                Container(
                  width: 43,
                  height: 43,
                  decoration: BoxDecoration(
                    color: AppColors.warningBackground,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: const Icon(
                    Icons.directions_bus_outlined,
                    color: amber,
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Evening Route',
                        style: TextStyle(
                          color: text,
                          fontWeight: FontWeight.w800,
                          fontSize: 14,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Toyota Hiace ÃƒÆ’Ã¢â‚¬Å¡Ãƒâ€šÃ‚Â· Driver paused',
                        style: TextStyle(color: muted, fontSize: 11),
                      ),
                    ],
                  ),
                ),
                statusPill('PAUSED'),
                const SizedBox(width: 4),
                const Icon(Icons.chevron_right, color: muted, size: 19),
              ],
            ),
          ),
        ),

        // Weekend service
        card(
          InkWell(
            onTap: () => go('/tracking-status'),
            borderRadius: BorderRadius.circular(12),
            child: Row(
              children: [
                Container(
                  width: 43,
                  height: 43,
                  decoration: BoxDecoration(
                    color: AppColors.neutralBackground,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: const Icon(
                    Icons.directions_bus_outlined,
                    color: muted,
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Weekend Route',
                        style: TextStyle(
                          color: text,
                          fontWeight: FontWeight.w800,
                          fontSize: 14,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Toyota Hiace ÃƒÆ’Ã¢â‚¬Å¡Ãƒâ€šÃ‚Â· Driver offline',
                        style: TextStyle(color: muted, fontSize: 11),
                      ),
                    ],
                  ),
                ),
                statusPill('OFFLINE'),
                const SizedBox(width: 4),
                const Icon(Icons.chevron_right, color: muted, size: 19),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget vehicleList() {
    return VehicleListScreen(onNavigate: go);
  }

  Widget servicesList() {
    return ServicesListScreen(onNavigate: go);
  }

  Widget formScreen() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        heading(data.title, subtitle: data.subtitle),
        for (final f in data.fields)
          field(
            f.split('|').first.trim(),
            hint: f.contains('|') ? f.split('|').last.trim() : null,
            initial: path == '/edit-vehicle'
                ? (f.contains('name')
                      ? 'Toyota Hiace'
                      : f.contains('type')
                      ? 'Van'
                      : f.contains('Registration')
                      ? 'ABC-123'
                      : 'White')
                : path == '/edit-profile'
                ? (f.contains('Full')
                      ? 'Sara Ahmed'
                      : f.contains('Email')
                      ? 'sara@example.com'
                      : '+92 300 0000000')
                : null,
            obscure: f.toLowerCase().contains('password'),
          ),
        if (path == '/create-service') ...[
          sectionTitle('Vehicle'),
          card(
            const Row(
              children: [
                Icon(Icons.directions_bus, color: green),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Toyota Hiace ÃƒÆ’Ã†â€™ÃƒÂ¢Ã¢â€šÂ¬Ã…Â¡ÃƒÆ’Ã¢â‚¬Å¡Ãƒâ€šÃ‚Â· ABC-123',
                    style: TextStyle(fontWeight: FontWeight.bold, color: text),
                  ),
                ),
                Icon(Icons.keyboard_arrow_down),
              ],
            ),
          ),
          card(
            const Text(
              'A unique, permanent join code is generated when you create this service.',
              style: TextStyle(color: green, fontSize: 12),
            ),
          ),
        ],
        const SizedBox(height: 12),
        primaryButton(data.primary, data.next),
      ],
    );
  }

  Widget serviceDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        heading('Morning Route', status: 'LIVE'),
        card(
          Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'JOIN CODE',
                  style: TextStyle(
                    color: green,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'TCP-7K2M',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w900,
                    color: green,
                    letterSpacing: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  OutlinedButton(onPressed: () {}, child: const Text('Copy')),
                  const SizedBox(width: 8),
                  OutlinedButton(onPressed: () {}, child: const Text('Share')),
                ],
              ),
            ],
          ),
          color: mint,
        ),
        card(
          Column(
            children: [
              infoRow('Vehicle', 'Toyota Hiace'),
              infoRow('Status', 'Live'),
              infoRow('Members', '12'),
            ],
          ),
        ),
        sectionTitle('Members'),
        card(
          const Column(
            children: [
              ListTile(
                leading: CircleAvatar(backgroundColor: mint, child: Text('A')),
                title: Text('Ayesha K.'),
                trailing: Text('Remove', style: TextStyle(color: red)),
              ),
              Divider(),
              ListTile(
                leading: CircleAvatar(backgroundColor: mint, child: Text('B')),
                title: Text('Bilal R.'),
                trailing: Text('Remove', style: TextStyle(color: red)),
              ),
            ],
          ),
        ),
        primaryButton('Open Live Tracking', '/driver-live-tracking'),
        const SizedBox(height: 10),
        secondaryButton('Pause Service', '/pause-service'),
      ],
    );
  }

  Widget joinCode() {
    return Column(
      children: [
        heading(
          'Join Code',
          subtitle: 'Permanent ÃƒÆ’Ã†â€™ÃƒÂ¢Ã¢â€šÂ¬Ã…Â¡ÃƒÆ’Ã¢â‚¬Å¡Ãƒâ€šÃ‚Â· Unique to this service',
        ),
        const SizedBox(height: 18),
        card(
          Column(
            children: [
              const Icon(Icons.key, color: green, size: 42),
              const SizedBox(height: 15),
              const Text('Morning Route', style: TextStyle(color: muted)),
              const SizedBox(height: 10),
              const Text(
                'TCP-7K2M',
                style: TextStyle(
                  color: green,
                  fontSize: 31,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Permanent ÃƒÆ’Ã†â€™ÃƒÂ¢Ã¢â€šÂ¬Ã…Â¡ÃƒÆ’Ã¢â‚¬Å¡Ãƒâ€šÃ‚Â· Unique to this service',
                style: TextStyle(color: muted, fontSize: 12),
              ),
            ],
          ),
          color: mint,
        ),
        primaryButton('Copy Code', '/my-services'),
        const SizedBox(height: 10),
        secondaryButton('Share Code', '/my-services'),
        const SizedBox(height: 15),
        card(
          const Text(
            'Anyone with this code can join. You can remove members at any time from Service Details.',
            style: TextStyle(color: green, fontSize: 12),
          ),
        ),
        const SizedBox(height: 40),
        TextButton(
          onPressed: () => go('/my-services'),
          child: const Text(
            'Done',
            style: TextStyle(color: green, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }

  Widget liveTracking() {
    return Column(
      children: [
        heading('Driver Live Tracking', status: 'LIVE'),
        mapPreview(),
        card(
          Column(
            children: [
              const Row(
                children: [
                  Icon(Icons.directions_bus, color: green),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Toyota Hiace',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: text,
                      ),
                    ),
                  ),
                  Text(
                    'LIVE',
                    style: TextStyle(color: green, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 7),
              const Text(
                'Sharing to 2 services ÃƒÆ’Ã†â€™ÃƒÂ¢Ã¢â€šÂ¬Ã…Â¡ÃƒÆ’Ã¢â‚¬Å¡Ãƒâ€šÃ‚Â· Updated just now',
                style: TextStyle(color: muted, fontSize: 12),
              ),
              const SizedBox(height: 12),
              SwitchListTile(
                value: morningEnabled,
                onChanged: (v) => setState(() => morningEnabled = v),
                title: const Text('Morning Route'),
                subtitle: const Text('12 passengers'),
                activeThumbColor: green,
              ),
              SwitchListTile(
                value: eveningEnabled,
                onChanged: (v) => setState(() => eveningEnabled = v),
                title: const Text('Evening Route'),
                subtitle: const Text(
                  '8 passengers ÃƒÆ’Ã†â€™ÃƒÂ¢Ã¢â€šÂ¬Ã…Â¡ÃƒÆ’Ã¢â‚¬Å¡Ãƒâ€šÃ‚Â· Paused',
                ),
                activeThumbColor: green,
              ),
            ],
          ),
        ),
        primaryButton('Stop Sharing', '/stop-sharing', color: AppColors.red),
      ],
    );
  }

  Widget passengerDetails() {
    return Column(
      children: [
        heading('Morning Route', status: 'LIVE'),
        card(
          Column(
            children: [
              infoRow('Vehicle', 'Toyota Hiace'),
              infoRow('Registration', 'ABC-123'),
              infoRow('Status', 'Live'),
            ],
          ),
        ),
        card(
          ListTile(
            leading: const Icon(Icons.location_on, color: green),
            title: const Text(
              'Your pickup point',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: const Text('Block 7 Bus Stop'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => go('/pickup-point'),
          ),
        ),
        card(
          ListTile(
            leading: const Icon(
              Icons.notifications_active_outlined,
              color: green,
            ),
            title: const Text('ETA alert'),
            subtitle: const Text('When ETA reaches 10 min'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => go('/eta-settings'),
          ),
        ),
        card(
          const Text(
            'ETA is an estimate, not a guarantee.',
            style: TextStyle(color: green, fontSize: 12),
          ),
        ),
        primaryButton('View Live Map', '/passenger-live-map'),
      ],
    );
  }

  Widget mapScreen({bool pickup = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        heading(
          pickup ? 'Select Pickup Point' : 'Live Tracking',
          subtitle: pickup
              ? 'Choose your preferred pickup location'
              : 'Morning Route ÃƒÆ’Ã¢â‚¬Å¡Ãƒâ€šÃ‚Â· Real-time tracking',
          status: pickup ? null : 'LIVE',
        ),

        // Map preview
        mapPreview(pickup: pickup),

        if (!pickup) ...[
          // ETA information
          card(
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.access_time_rounded, color: green, size: 19),
                    SizedBox(width: 8),
                    Text(
                      'ESTIMATED ARRIVAL',
                      style: TextStyle(
                        color: muted,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1,
                      ),
                    ),
                    Spacer(),
                    Text(
                      'LIVE',
                      style: TextStyle(
                        color: green,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '~8',
                      style: TextStyle(
                        color: green,
                        fontSize: 42,
                        height: 1,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 7, bottom: 5),
                      child: Text(
                        'MINUTES',
                        style: TextStyle(
                          color: muted,
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 7),
                const Text(
                  'Estimated arrival ÃƒÆ’Ã¢â‚¬Å¡Ãƒâ€šÃ‚Â· Time may change',
                  style: TextStyle(color: muted, fontSize: 11),
                ),
                const SizedBox(height: 15),
                Container(
                  height: 6,
                  decoration: BoxDecoration(
                    color: mint,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: 0.68,
                    child: Container(
                      decoration: BoxDecoration(
                        color: green,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Vehicle details
          card(
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'YOUR RIDE',
                  style: TextStyle(
                    color: muted,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Container(
                      height: 48,
                      width: 48,
                      decoration: BoxDecoration(
                        color: mint,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.directions_bus_rounded,
                        color: green,
                        size: 26,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Toyota Hiace',
                            style: TextStyle(
                              color: text,
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'ABC-123 ÃƒÆ’Ã¢â‚¬Å¡Ãƒâ€šÃ‚Â· White Van',
                            style: TextStyle(color: muted, fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                    statusPill('LIVE'),
                  ],
                ),
                const Divider(height: 25, color: border),
                infoRow('Service', 'Morning Route'),
                infoRow('Distance remaining', '2.4 km'),
                infoRow('Location status', 'Sharing live'),
              ],
            ),
          ),

          // Pickup point
          card(
            Row(
              children: [
                Container(
                  height: 43,
                  width: 43,
                  decoration: BoxDecoration(
                    color: mint,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: const Icon(Icons.location_on_rounded, color: green),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'YOUR PICKUP POINT',
                        style: TextStyle(
                          color: muted,
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.7,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Block 7 Bus Stop',
                        style: TextStyle(
                          color: text,
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => go('/pickup-point'),
                  tooltip: 'Change pickup point',
                  icon: const Icon(Icons.edit_outlined, color: green, size: 19),
                ),
              ],
            ),
          ),
        ] else ...[
          // Pickup point selection details
          card(
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'SELECTED PICKUP POINT',
                  style: TextStyle(
                    color: muted,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 12),
                const Row(
                  children: [
                    Icon(Icons.location_on_rounded, color: green, size: 23),
                    SizedBox(width: 9),
                    Expanded(
                      child: Text(
                        'Block 7 Bus Stop',
                        style: TextStyle(
                          color: text,
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const Text(
                  'Move the map or search to select your preferred stop.',
                  style: TextStyle(color: muted, fontSize: 12, height: 1.5),
                ),
              ],
            ),
          ),
        ],

        const SizedBox(height: 5),
        primaryButton(
          pickup ? 'Confirm Pickup Point' : 'Change Pickup Point',
          pickup ? '/eta-settings' : '/pickup-point',
        ),
        if (pickup) ...[
          const SizedBox(height: 10),
          secondaryButton('Cancel', '/passenger-live-map'),
        ],
        const SizedBox(height: 12),
      ],
    );
  }

  Widget etaSettings() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        heading('ETA Alerts'),
        card(
          SwitchListTile(
            value: etaEnabled,
            onChanged: (v) => setState(() => etaEnabled = v),
            activeThumbColor: green,
            title: const Text(
              'Enable ETA alert',
              style: TextStyle(fontWeight: FontWeight.bold, color: text),
            ),
            subtitle: const Text('Get notified as your ride gets close'),
          ),
        ),
        sectionTitle('Alert me when ETA reaches'),
        Row(
          children: [5, 10, 15, 20]
              .map(
                (v) => Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 5),
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        backgroundColor: selectedEta == v
                            ? green
                            : Colors.white,
                        foregroundColor: selectedEta == v ? Colors.white : text,
                        side: BorderSide(
                          color: selectedEta == v ? green : border,
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      onPressed: () => setState(() => selectedEta = v),
                      child: Text(
                        '$v min',
                        style: const TextStyle(fontSize: 11),
                      ),
                    ),
                  ),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 15),
        sectionTitle('Notification preferences'),
        card(
          Column(
            children: [
              SwitchListTile(
                value: pushEnabled,
                onChanged: (v) => setState(() => pushEnabled = v),
                activeThumbColor: green,
                title: const Text('Push notification'),
              ),
              SwitchListTile(
                value: soundEnabled,
                onChanged: (v) => setState(() => soundEnabled = v),
                activeThumbColor: green,
                title: const Text('Sound'),
              ),
              SwitchListTile(
                value: vibrationEnabled,
                onChanged: (v) => setState(() => vibrationEnabled = v),
                activeThumbColor: green,
                title: const Text('Vibration'),
              ),
            ],
          ),
        ),
        card(
          const Text(
            'ETA is an estimate. The alert triggers once per tracking session, when the ETA crosses your selected threshold.',
            style: TextStyle(color: green, fontSize: 12),
          ),
        ),
        primaryButton('Save Preferences', '/passenger-service-details'),
      ],
    );
  }

  Widget trackingStatus() {
    return Column(
      children: [
        heading('Tracking Status'),
        card(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Morning Route',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: text,
                      ),
                    ),
                  ),
                  statusPill('LIVE'),
                ],
              ),
              const SizedBox(height: 10),
              const Text(
                'Last location update: 5 seconds ago',
                style: TextStyle(fontSize: 12, color: text),
              ),
              const SizedBox(height: 7),
              const Text(
                'ETA ~8 min (estimate)',
                style: TextStyle(fontWeight: FontWeight.bold, color: green),
              ),
            ],
          ),
          color: mint,
        ),
        sectionTitle('What the statuses mean'),
        card(
          Column(
            children: [
              infoRow('LIVE', 'Sharing location now'),
              infoRow('PAUSED', 'Driver paused this service'),
              infoRow('OFFLINE', 'No recent location'),
            ],
          ),
        ),
        card(
          const Text(
            'ETA is an estimate, not a guarantee.',
            style: TextStyle(color: green, fontSize: 12),
          ),
        ),
        primaryButton('View Live Map', '/passenger-live-map'),
      ],
    );
  }

  Widget profile() {
    final user = Supabase.instance.client.auth.currentUser;
    final email = user?.email ?? '';
    final metadataName =
        user?.userMetadata?['full_name']?.toString().trim() ?? '';

    final displayName = metadataName.isNotEmpty
        ? metadataName
        : (email.contains('@') ? email.split('@').first : 'User');

    final initial = displayName.isNotEmpty ? displayName[0].toUpperCase() : 'U';

    final role = path.startsWith('/driver') ? 'Driver' : 'Passenger';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          margin: const EdgeInsets.only(top: 8, bottom: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.lightBlue,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: AppColors.border.withValues(alpha: 0.75)),
            boxShadow: const [
              BoxShadow(
                color: AppColors.shadow,
                blurRadius: 15,
                offset: Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.person_rounded,
                  color: AppColors.navy,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'My Profile',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                        color: AppColors.navy,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Manage your personal information',
                      style: TextStyle(
                        fontSize: 11,
                        color: AppColors.secondaryText,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        // Profile information card
        Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 20),
          padding: const EdgeInsets.all(21),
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
                blurRadius: 18,
                offset: Offset(0, 7),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 66,
                height: 66,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.16),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.35),
                    width: 2,
                  ),
                ),
                child: Center(
                  child: Text(
                    initial,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 27,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 15),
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
                      email,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.78),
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

        const Padding(
          padding: EdgeInsets.only(bottom: 10, left: 3),
          child: Text(
            'ACCOUNT SETTINGS',
            style: TextStyle(
              color: muted,
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.1,
            ),
          ),
        ),

        card(
          Column(
            children: [
              ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                leading: const Icon(Icons.person_outline, color: green),
                title: const Text(
                  'Edit Profile',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: const Text('Update your personal information'),
                trailing: const Icon(Icons.chevron_right, color: muted),
                onTap: () => context.push('/edit-profile'),
              ),
              const Divider(height: 1, color: border),
              ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                leading: const Icon(
                  Icons.notifications_none_rounded,
                  color: green,
                ),
                title: const Text(
                  'Notifications',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: const Text('Manage your notification preferences'),
                trailing: const Icon(Icons.chevron_right, color: muted),
                onTap: () => context.push('/notifications'),
              ),
              const Divider(height: 1, color: border),
              const ListTile(
                contentPadding: EdgeInsets.symmetric(horizontal: 5),
                leading: Icon(Icons.location_on_outlined, color: green),
                title: Text(
                  'Location Permission',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text('Location access settings'),
                trailing: Icon(Icons.chevron_right, color: muted),
              ),
              const Divider(height: 1, color: border),
              const ListTile(
                contentPadding: EdgeInsets.symmetric(horizontal: 5),
                leading: Icon(Icons.shield_outlined, color: green),
                title: Text(
                  'Privacy & Security',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text('Keep your account secure'),
                trailing: Icon(Icons.chevron_right, color: muted),
              ),
              const Divider(height: 1, color: border),
              const ListTile(
                contentPadding: EdgeInsets.symmetric(horizontal: 5),
                leading: Icon(Icons.help_outline_rounded, color: green),
                title: Text(
                  'Help & Support',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text('Get assistance with TCP'),
                trailing: Icon(Icons.chevron_right, color: muted),
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 7),
        ),

        const SizedBox(height: 5),

        SizedBox(
          width: double.infinity,
          height: 54,
          child: OutlinedButton.icon(
            onPressed: logout,
            icon: const Icon(Icons.logout_rounded, color: red),
            label: const Text(
              'Log Out',
              style: TextStyle(
                color: red,
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
            style: OutlinedButton.styleFrom(
              backgroundColor: Colors.white,
              side: BorderSide(color: red.withValues(alpha: 0.35)),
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

  Widget notifications() {
    final entries = [
      (
        'Morning Route is now live',
        'Your driver started sharing location.',
        '2 min ago',
        Icons.play_arrow,
        mint,
      ),
      (
        'Arriving soon',
        'About 10 minutes away (estimate).',
        '5 min ago',
        Icons.access_time,
        pale,
      ),
      (
        'Evening Route paused',
        'Your driver paused this service.',
        '1 h ago',
        Icons.pause,
        AppColors.warningBackground,
      ),
      (
        'Access removed',
        'You were removed from Weekend Route.',
        'Yesterday',
        Icons.lock_outline,
        AppColors.errorBackground,
      ),
    ];
    return Column(
      children: [
        heading('Notifications'),
        for (final e in entries)
          card(
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: e.$5,
                  child: Icon(e.$4, color: green),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        e.$1,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: text,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        e.$2,
                        style: const TextStyle(fontSize: 12, color: muted),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        e.$3,
                        style: const TextStyle(fontSize: 10, color: muted),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget stateScreen() {
    IconData icon = Icons.error_outline;
    Color iconColor = red;
    Color circle = AppColors.errorBackground;
    String title = data.title;
    String description = data.subtitle;
    String button = data.primary;
    String route = data.next;

    if (path == '/empty') {
      icon = Icons.list_alt;
      iconColor = green;
      circle = mint;
    } else if (path == '/permission-denied') {
      icon = Icons.location_off_outlined;
      iconColor = amber;
      circle = AppColors.warningBackground;
    } else if (path == '/offline' || path == '/driver-location-unavailable') {
      icon = Icons.signal_wifi_connected_no_internet_4;
      iconColor = muted;
      circle = AppColors.neutralBackground;
    } else if (path == '/access-denied') {
      icon = Icons.lock_outline;
    } else if (path == '/loading') {
      icon = Icons.hourglass_top;
      iconColor = green;
      circle = mint;
    }

    return Column(
      children: [
        const SizedBox(height: 65),
        Container(
          width: 105,
          height: 105,
          decoration: BoxDecoration(color: circle, shape: BoxShape.circle),
          child: Icon(icon, size: 43, color: iconColor),
        ),
        const SizedBox(height: 23),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.w800,
            color: text,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          description,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 13, height: 1.6, color: muted),
        ),
        const SizedBox(height: 24),
        if (path == '/driver-location-unavailable')
          card(
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Turn on device location'),
                SizedBox(height: 12),
                Text('Allow TCP to use precise location'),
                SizedBox(height: 12),
                Text('Check your internet connection'),
              ],
            ),
          ),
        if (path == '/offline' || path == '/driver-location-unavailable')
          statusPill('OFFLINE'),
        const SizedBox(height: 24),
        if (button.isNotEmpty) primaryButton(button, route),
        if (data.secondary.isNotEmpty) ...[
          const SizedBox(height: 10),
          secondaryButton(data.secondary, data.secondaryNext),
        ],
      ],
    );
  }

  Widget genericCards() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        heading(data.title, subtitle: data.subtitle),
        for (final item in data.cards)
          card(
            Text(
              item.replaceAll(
                '|',
                ' ÃƒÆ’Ã†â€™ÃƒÂ¢Ã¢â€šÂ¬Ã…Â¡ÃƒÆ’Ã¢â‚¬Å¡Ãƒâ€šÃ‚Â· ',
              ),
              style: const TextStyle(color: text, height: 1.5),
            ),
          ),
        if (data.fields.isNotEmpty)
          for (final f in data.fields) field(f),
        primaryButton(data.primary, data.next),
        if (data.secondary.isNotEmpty) ...[
          const SizedBox(height: 10),
          secondaryButton(data.secondary, data.secondaryNext),
        ],
      ],
    );
  }

  Widget content() {
    switch (path) {
      case '/driver-home':
        return DriverHomeScreen(onNavigate: go);
      case '/driver-home-offline':
        return DriverHomeScreen(offline: true, onNavigate: go);
      case '/passenger-home':
        return passengerHome();
      case '/my-vehicles':
        return vehicleList();
      case '/my-services':
      case '/joined-services':
        return servicesList();
      case '/create-vehicle':
      case '/edit-vehicle':
      case '/create-service':
      case '/edit-profile':
      case '/signup':
      case '/forgot-password':
      case '/join-service':
      case '/join-invalid':
        return formScreen();
      case '/service-details':
        return serviceDetails();
      case '/join-code':
        return joinCode();
      case '/driver-live-tracking':
        return liveTracking();
      case '/passenger-service-details':
        return passengerDetails();
      case '/passenger-live-map':
        return mapScreen();
      case '/pickup-point':
        return mapScreen(pickup: true);
      case '/eta-settings':
        return etaSettings();
      case '/tracking-status':
        return trackingStatus();
      case '/profile-settings':
        return profile();
      case '/notifications':
        return notifications();
      case '/loading':
      case '/empty':
      case '/error':
      case '/permission-denied':
      case '/offline':
      case '/access-denied':
      case '/driver-location-unavailable':
        return stateScreen();
      case '/pause-service':
      case '/stop-sharing':
        return Column(
          children: [
            const SizedBox(height: 65),
            const Icon(Icons.pause_circle_outline, size: 75, color: amber),
            const SizedBox(height: 20),
            Text(
              data.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: text,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              data.subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(color: muted, height: 1.5),
            ),
            const SizedBox(height: 20),
            card(
              Text(
                data.cards.isNotEmpty
                    ? data.cards.first
                    : 'Your sharing settings will be updated.',
                style: const TextStyle(color: green),
              ),
            ),
            primaryButton(data.primary, data.next, color: AppColors.red),
            const SizedBox(height: 10),
            secondaryButton(data.secondary, data.secondaryNext),
          ],
        );
      case '/role-selection':
        return Column(
          children: [
            heading(data.title, subtitle: data.subtitle),
            card(
              ListTile(
                leading: const CircleAvatar(
                  backgroundColor: mint,
                  child: Icon(Icons.directions_bus, color: green),
                ),
                title: const Text(
                  'Driver',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: const Text(
                  'Create a vehicle and services, share join codes and control live location.',
                ),
                onTap: () => go('/driver-home'),
              ),
            ),
            card(
              ListTile(
                leading: const CircleAvatar(
                  backgroundColor: mint,
                  child: Icon(Icons.location_on_outlined, color: green),
                ),
                title: const Text(
                  'Passenger',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: const Text(
                  'Join a service with a code, pick your stop and get ETA alerts.',
                ),
                onTap: () => go('/passenger-home'),
              ),
            ),
          ],
        );
      case '/join-success':
        return Column(
          children: [
            const SizedBox(height: 75),
            const CircleAvatar(
              radius: 48,
              backgroundColor: mint,
              child: Icon(Icons.check, color: green, size: 45),
            ),
            const SizedBox(height: 22),
            Text(
              data.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.w800,
                color: text,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              data.subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(color: muted),
            ),
            const SizedBox(height: 20),
            card(
              const ListTile(
                leading: Icon(Icons.directions_bus, color: green),
                title: Text('Morning Route'),
                subtitle: Text(
                  'Toyota Hiace ÃƒÆ’Ã†â€™ÃƒÂ¢Ã¢â€šÂ¬Ã…Â¡ÃƒÆ’Ã¢â‚¬Å¡Ãƒâ€šÃ‚Â· ABC-123',
                ),
              ),
            ),
            const SizedBox(height: 35),
            primaryButton(data.primary, data.next),
            const SizedBox(height: 10),
            secondaryButton(data.secondary, data.secondaryNext),
          ],
        );
      default:
        return genericCards();
    }
  }

  bool get showNav {
    const hidden = [
      '/signup',
      '/forgot-password',
      '/role-selection',
      '/create-vehicle',
      '/edit-vehicle',
      '/create-service',
      '/join-service',
      '/join-invalid',
      '/join-success',
      '/join-code',
      '/pause-service',
      '/stop-sharing',
      '/driver-location-unavailable',
      '/passenger-service-details',
      '/pickup-point',
      '/eta-settings',
      '/tracking-status',
      '/loading',
      '/empty',
      '/error',
      '/permission-denied',
      '/offline',
    ];
    return !hidden.contains(path);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                    children: [content()],
                  ),
                ),
                if (showNav) bottomNav(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
