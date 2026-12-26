import 'package:material_ui/material_ui.dart';
import 'package:tcp/app/theme/app_colors.dart';

class VehicleListScreen extends StatelessWidget {
  final ValueChanged<String> onNavigate;

  const VehicleListScreen({super.key, required this.onNavigate});

  static const Color green = AppColors.navy;
  static const Color mint = AppColors.lightBlue;
  static const Color text = AppColors.text;
  static const Color muted = AppColors.secondaryText;
  static const Color border = AppColors.border;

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
                  'ABC-123 · White Van',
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

  Widget statusPill(String value) {
    final v = value.toUpperCase();

    final Color statusColor = v.contains('LIVE')
        ? green
        : v.contains('PAUSED')
        ? AppColors.amber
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
          Icon(Icons.circle, size: 7, color: statusColor),
          const SizedBox(width: 5),
          Text(
            value.toUpperCase(),
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w800,
              color: statusColor,
            ),
          ),
        ],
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
        onPressed: () => onNavigate(route),
        child: Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
      ),
    );
  }

  Widget serviceCard(
    String name,
    String code,
    String status,
    String passengers,
  ) {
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
        ],
      ),
    );
  }

  Widget _screenHeader(String title, String subtitle, IconData icon) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 22),
      decoration: BoxDecoration(
        color: AppColors.navy,
        borderRadius: BorderRadius.circular(24),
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
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  subtitle,
                  style: const TextStyle(fontSize: 11, color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: .14),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(icon, color: Colors.white, size: 25),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _screenHeader(
          'My Vehicles',
          'Manage your vehicle and linked services',
          Icons.airport_shuttle_rounded,
        ),
        card(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              vehicleCard(),
              infoRow('Type', 'Van'),
              infoRow('Color', 'White'),
              infoRow('Linked services', '2'),
              secondaryButton('Edit Vehicle', '/edit-vehicle'),
              secondaryButton('Add Vehicle', '/create-vehicle'),
            ],
          ),
        ),
        card(
          const Text(
            'One vehicle per driver account. You can link it to multiple services.',
            style: TextStyle(color: green, fontSize: 12),
          ),
        ),
        const Padding(
          padding: EdgeInsets.only(top: 5, bottom: 14),
          child: Text(
            'Linked services',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: text,
            ),
          ),
        ),
        serviceCard('Morning Route', 'TCP-7K2M', 'LIVE', 'Code TCP-7K2M'),
        serviceCard('Evening Route', 'TCP-9Q4X', 'PAUSED', 'Code TCP-9Q4X'),
      ],
    );
  }
}
