import 'package:material_ui/material_ui.dart';
import 'package:tcp/app/theme/app_colors.dart';

class DriverHomeScreen extends StatelessWidget {
  final bool offline;
  final ValueChanged<String> onNavigate;

  const DriverHomeScreen({
    super.key,
    this.offline = false,
    required this.onNavigate,
  });

  static const Color green = AppColors.navy;
  static const Color mint = AppColors.lightBlue;
  static const Color text = AppColors.text;
  static const Color muted = AppColors.secondaryText;
  static const Color border = AppColors.border;
  static const Color amber = AppColors.amber;

  Widget card(Widget child, {Color color = Colors.white}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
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
                  'ABC-123 Ãƒâ€šÃ‚Â· White Van',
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
              onPressed: () => onNavigate(route ?? ''),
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
        onPressed: () => onNavigate(route),
        child: Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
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
                  'ÃƒÂ¢Ã…â€™Ã‹Å“  $code',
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
                onPressed: () => onNavigate(route ?? '/service-details'),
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

  @override
  Widget build(BuildContext context) {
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
}
