import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:tcp/app/theme/app_colors.dart';
import 'package:tcp/features/shared/domain/models/tcp_screen_data.dart';
import 'package:tcp/features/driver/presentation/screens/driver_home_screen.dart';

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

  void go(String route) {
    if (route.isNotEmpty) context.go(route);
  }

  Widget card(
    Widget child, {
    Color color = Colors.white,
    EdgeInsets padding = const EdgeInsets.all(16),
  }) {
    return Container(
      width: double.infinity,
      padding: padding,
      margin: const EdgeInsets.only(bottom: 13),
      decoration: BoxDecoration(
        color: color,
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
      child: child,
    );
  }

  Widget heading(String title, {String? subtitle, String? status}) {
    return Padding(
      padding: const EdgeInsets.only(top: 15, bottom: 18),
      child: Row(
        children: [
          InkWell(
            onTap: () => context.pop(),
            borderRadius: BorderRadius.circular(30),
            child: Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.arrow_back, color: green, size: 20),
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
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                    color: text,
                  ),
                ),
                if (subtitle != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      subtitle,
                      style: const TextStyle(fontSize: 12, color: muted),
                    ),
                  ),
              ],
            ),
          ),
          if (status != null) statusPill(status),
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
                  'ABC-123 ÃƒÆ’Ã¢â‚¬Å¡Ãƒâ€šÃ‚Â· White Van',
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
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: mint,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'ÃƒÆ’Ã‚Â¢Ãƒâ€¦Ã¢â‚¬â„¢Ãƒâ€¹Ã…â€œ  $code',
                  style: const TextStyle(
                    color: green,
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                passengers,
                style: const TextStyle(fontSize: 11, color: muted),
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
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(item.$2, color: active ? green : muted, size: 21),
                    const SizedBox(height: 4),
                    Text(
                      item.$1,
                      style: TextStyle(
                        fontSize: 10,
                        color: active ? green : muted,
                        fontWeight: active
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  ],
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
        const Text(
          'Good morning',
          style: TextStyle(color: muted, fontSize: 12),
        ),
        const Text(
          'Your Rides',
          style: TextStyle(
            fontSize: 24,
            color: text,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 18),
        card(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'NEXT ARRIVAL',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: green,
                      ),
                    ),
                  ),
                  statusPill('LIVE'),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                'Morning Route',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: text,
                ),
              ),
              const SizedBox(height: 4),
              const Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '~8 min',
                    style: TextStyle(
                      fontSize: 31,
                      fontWeight: FontWeight.w900,
                      color: green,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(bottom: 6, left: 5),
                    child: Text(
                      'estimated',
                      style: TextStyle(fontSize: 11, color: muted),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              primaryButton('View Live Location', '/passenger-live-map'),
            ],
          ),
          color: mint,
        ),
        secondaryButton('Join New Service', '/join-service'),
        sectionTitle(
          'Joined Services',
          action: 'See all',
          route: '/joined-services',
        ),
        serviceCard(
          'Morning Route',
          'Toyota Hiace',
          'LIVE',
          'ETA ~8 min',
          route: '/passenger-service-details',
        ),
        serviceCard(
          'Evening Route',
          'Toyota Hiace',
          'PAUSED',
          'Driver paused sharing',
          route: '/passenger-service-details',
        ),
        serviceCard(
          'Weekend Route',
          'Toyota Hiace',
          'OFFLINE',
          'Driver is offline',
          route: '/tracking-status',
        ),
      ],
    );
  }

  Widget vehicleList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'My Vehicles',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.w800,
            color: text,
          ),
        ),
        const SizedBox(height: 18),
        card(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              vehicleCard(),
              infoRow('Type', 'Van'),
              infoRow('Color', 'White'),
              infoRow('Linked services', '2'),
              secondaryButton('Edit Vehicle', '/edit-vehicle'),
            ],
          ),
        ),
        card(
          const Text(
            'ÃƒÆ’Ã‚Â¢ÃƒÂ¢Ã¢â€šÂ¬Ã…â€œÃƒâ€¹Ã…â€œ  One vehicle per driver account. You can link it to multiple services.',
            style: TextStyle(color: green, fontSize: 12),
          ),
        ),
        sectionTitle('Linked services'),
        serviceCard('Morning Route', 'TCP-7K2M', 'LIVE', 'Code TCP-7K2M'),
        serviceCard('Evening Route', 'TCP-9Q4X', 'PAUSED', 'Code TCP-9Q4X'),
      ],
    );
  }

  Widget servicesList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'My Services',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.w800,
            color: text,
          ),
        ),
        const SizedBox(height: 18),
        serviceCard(
          'Morning Route',
          'TCP-7K2M',
          'LIVE',
          '12 passengers',
          action: 'Pause',
          route: '/pause-service',
        ),
        serviceCard(
          'Evening Route',
          'TCP-9Q4X',
          'PAUSED',
          '8 passengers',
          action: 'Resume',
          route: '/service-details',
        ),
        serviceCard(
          'Weekend Route',
          'TCP-3M8D',
          'OFFLINE',
          '5 passengers',
          route: '/service-details',
        ),
        primaryButton('Create Service', '/create-service'),
      ],
    );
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
                    'Toyota Hiace ÃƒÆ’Ã¢â‚¬Å¡Ãƒâ€šÃ‚Â· ABC-123',
                    style: TextStyle(fontWeight: FontWeight.bold, color: text),
                  ),
                ),
                Icon(Icons.keyboard_arrow_down),
              ],
            ),
          ),
          card(
            const Text(
              'ÃƒÆ’Ã‚Â¢Ãƒâ€¦Ã¢â‚¬â„¢Ãƒâ€¹Ã…â€œ  A unique, permanent join code is generated when you create this service.',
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
          subtitle: 'Permanent ÃƒÆ’Ã¢â‚¬Å¡Ãƒâ€šÃ‚Â· Unique to this service',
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
                'Permanent ÃƒÆ’Ã¢â‚¬Å¡Ãƒâ€šÃ‚Â· Unique to this service',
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
                'Sharing to 2 services ÃƒÆ’Ã¢â‚¬Å¡Ãƒâ€šÃ‚Â· Updated just now',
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
                  '8 passengers ÃƒÆ’Ã¢â‚¬Å¡Ãƒâ€šÃ‚Â· Paused',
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
      children: [
        heading(
          pickup ? 'Select Pickup Point' : 'Live Map',
          subtitle: pickup
              ? 'Search a stop or area'
              : 'Arriving in ~8 min ÃƒÆ’Ã¢â‚¬Å¡Ãƒâ€šÃ‚Â· Updated 5 sec ago',
        ),
        mapPreview(pickup: pickup),
        card(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                pickup ? 'Pickup point' : 'Arriving in',
                style: const TextStyle(color: muted, fontSize: 12),
              ),
              const SizedBox(height: 6),
              Text(
                pickup ? 'Block 7 Bus Stop' : '~8 min',
                style: const TextStyle(
                  color: green,
                  fontSize: 27,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Text(
                pickup ? 'Selected on map' : 'Estimated arrival ÃƒÆ’Ã¢â‚¬Å¡Ãƒâ€šÃ‚Â· Updated 5 sec ago',
                style: const TextStyle(color: muted, fontSize: 12),
              ),
              const SizedBox(height: 12),
              if (!pickup)
                Row(
                  children: [
                    Expanded(
                      child: card(
                        const Text(
                          '2.4 km away',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: text,
                          ),
                        ),
                        color: pale,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: card(
                        const Text(
                          'Toyota Hiace',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: text,
                          ),
                        ),
                        color: pale,
                      ),
                    ),
                  ],
                ),
              if (pickup)
                const Text(
                  'Drag the map or search to move your pickup point.',
                  style: TextStyle(color: muted, fontSize: 12),
                ),
            ],
          ),
        ),
        primaryButton(
          pickup ? 'Confirm Pickup Point' : 'Update Pickup Point',
          pickup ? '/eta-settings' : '/pickup-point',
        ),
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
    return Column(
      children: [
        heading('Profile'),
        card(
          Row(
            children: [
              const CircleAvatar(
                radius: 29,
                backgroundColor: mint,
                child: Text(
                  'S',
                  style: TextStyle(
                    color: green,
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Sara Ahmed',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      color: text,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    'Passenger',
                    style: TextStyle(color: muted, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
        ),
        card(
          Column(
            children: [
              ListTile(
                leading: const Icon(Icons.person_outline, color: green),
                title: const Text('Edit Profile'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => go('/edit-profile'),
              ),
              ListTile(
                leading: const Icon(Icons.notifications_none, color: green),
                title: const Text('Notifications'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => go('/notifications'),
              ),
              const ListTile(
                leading: Icon(Icons.location_on_outlined, color: green),
                title: Text('Location Permission'),
                trailing: Icon(Icons.chevron_right),
              ),
              const ListTile(
                leading: Icon(Icons.shield_outlined, color: green),
                title: Text('Privacy & Security'),
                trailing: Icon(Icons.chevron_right),
              ),
              const ListTile(
                leading: Icon(Icons.help_outline, color: green),
                title: Text('Help & Support'),
                trailing: Icon(Icons.chevron_right),
              ),
            ],
          ),
        ),
        secondaryButton('Log Out', '/login'),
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
                Text(
                  'ÃƒÆ’Ã‚Â¢Ãƒâ€¦Ã¢â‚¬Å“ÃƒÂ¢Ã¢â€šÂ¬Ã…â€œ  Turn on device location',
                ),
                SizedBox(height: 12),
                Text(
                  'ÃƒÆ’Ã‚Â¢Ãƒâ€¦Ã¢â‚¬Å“ÃƒÂ¢Ã¢â€šÂ¬Ã…â€œ  Allow TCP to use precise location',
                ),
                SizedBox(height: 12),
                Text(
                  'ÃƒÆ’Ã‚Â¢Ãƒâ€¦Ã¢â‚¬Å“ÃƒÂ¢Ã¢â€šÂ¬Ã…â€œ  Check your internet connection',
                ),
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
              item.replaceAll('|', ' ÃƒÆ’Ã¢â‚¬Å¡Ãƒâ€šÃ‚Â· '),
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
            primaryButton('Continue as Driver', '/driver-home'),
            const SizedBox(height: 10),
            secondaryButton('Continue as Passenger', '/passenger-home'),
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
                subtitle: Text('Toyota Hiace ÃƒÆ’Ã¢â‚¬Å¡Ãƒâ€šÃ‚Â· ABC-123'),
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
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 9, 20, 0),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '9:41',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: text,
                        ),
                      ),
                      Text(
                        '5G   88%',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: text,
                        ),
                      ),
                    ],
                  ),
                ),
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
