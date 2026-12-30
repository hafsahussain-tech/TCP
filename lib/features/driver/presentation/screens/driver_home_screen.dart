import 'package:material_ui/material_ui.dart';
import 'package:tcp/app/theme/app_colors.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tcp/features/driver/domain/entities/vehicle.dart';
import 'package:tcp/features/driver/presentation/providers/driver_providers.dart';
import 'package:tcp/features/driver/domain/entities/transport_service.dart';
import 'package:tcp/features/location/presentation/providers/location_sharing_controller.dart';

class DriverHomeScreen extends ConsumerWidget {
  final bool offline;
  final ValueChanged<String> onNavigate;

  const DriverHomeScreen({
    super.key,
    this.offline = false,
    required this.onNavigate,
  });

  static const Color navy = AppColors.navy;
  static const Color paleBlue = AppColors.lightBlue;
  static const Color textColor = AppColors.text;
  static const Color muted = AppColors.secondaryText;
  static const Color border = AppColors.border;

  Widget _status(String value) {
    final v = value.toUpperCase();
    final Color color = v == 'LIVE'
        ? navy
        : (v == 'PAUSED' ? AppColors.amber : muted);
    final Color background = v == 'LIVE'
        ? paleBlue
        : (v == 'PAUSED'
              ? AppColors.warningBackground
              : AppColors.neutralBackground);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.circle, size: 7, color: color),
          const SizedBox(width: 6),
          Text(
            v,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w800,
              color: color,
              letterSpacing: .5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _panel(Widget child, {Color color = Colors.white}) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(17),
    margin: const EdgeInsets.only(bottom: 14),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(22),
      border: Border.all(color: border.withValues(alpha: .75)),
      boxShadow: const [
        BoxShadow(
          color: AppColors.shadow,
          blurRadius: 18,
          offset: Offset(0, 6),
        ),
      ],
    ),
    child: child,
  );

  Widget _vehicleCard(AsyncValue<List<Vehicle>> vehicles) {
    final (title, subtitle) = vehicles.when(
      loading: () => ('Loading...', 'Please wait'),
      error: (error, stack) => ('Could not load', 'Tap to check My Vehicles'),
      data: (list) {
        if (list.isEmpty) return ('No vehicle yet', 'Tap to add your vehicle');
        final v = list.first;
        final details = [v.registrationNumber, v.vehicleType]
            .where((s) => s.isNotEmpty)
            .join('  ·  ');
        return (v.vehicleName, details);
      },
    );

    return GestureDetector(
      onTap: () => onNavigate('/my-vehicles'),
      child: _panel(
        Row(
          children: [
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                color: paleBlue,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Icon(
                Icons.airport_shuttle_rounded,
                color: navy,
                size: 30,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'MY VEHICLE',
                    style: TextStyle(
                      fontSize: 10,
                      color: muted,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 17,
                      color: textColor,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: const TextStyle(fontSize: 12, color: muted),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: muted, size: 24),
          ],
        ),
      ),
    );
  }
  Widget _sectionTitle(String title, {String? action, String? route}) =>
      Padding(
        padding: const EdgeInsets.fromLTRB(2, 7, 2, 11),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: textColor,
                ),
              ),
            ),
            if (action != null)
              TextButton(
                onPressed: () => onNavigate(route ?? ''),
                child: const Text(
                  'See all',
                  style: TextStyle(color: navy, fontWeight: FontWeight.w700),
                ),
              ),
          ],
        ),
      );

  Widget _serviceCard(
    String name,
    String code,
    String status,
    String passengers, {
    String? action,
    String? route,
  }) => _panel(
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
                  color: textColor,
                ),
              ),
            ),
            _status(status),
          ],
        ),
        const SizedBox(height: 13),
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
              decoration: BoxDecoration(
                color: paleBlue,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.confirmation_number_outlined,
                    size: 14,
                    color: navy,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    code,
                    style: const TextStyle(
                      color: navy,
                      fontWeight: FontWeight.w800,
                      fontSize: 11,
                      letterSpacing: .4,
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
            const Icon(Icons.people_outline_rounded, size: 15, color: muted),
            const SizedBox(width: 5),
            Text(
              passengers,
              style: const TextStyle(
                fontSize: 11,
                color: muted,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        if (action != null) ...[
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () => onNavigate(route ?? '/service-details'),
              child: Text(
                action,
                style: const TextStyle(
                  color: navy,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ],
    ),
  );

  Widget _servicesSection(AsyncValue<List<TransportService>> services, String? sharingVehicleId,) {
    return services.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) =>
          _panel(const Text('Could not load your services.')),
      data: (list) {
        if (list.isEmpty) {
          return _panel(
            const Text('No service yet. Create your first service.'),
          );
        }
        return Column(
          children: [
            for (final s in list.take(3))
              _serviceCard(
                s.serviceName,
                s.joinCode,
                !s.isActive ? 'PAUSED' : (s.vehicleId == sharingVehicleId ? 'LIVE' : 'OFFLINE'),
                '${s.passengerCount} ${s.passengerCount == 1 ? 'passenger' : 'passengers'}',
                action: 'View Details',
                route: '/service-details',
              ),
          ],
        );
      },
    );
  }

  Widget _sharingPanel(WidgetRef ref) {
    final sharing = ref.watch(locationSharingProvider);
    final controller = ref.read(locationSharingProvider.notifier);
    final list = ref.watch(myVehiclesProvider).value ?? const <Vehicle>[];
    final selected = ref.watch(selectedVehicleProvider);
    final vehicleId = sharing.vehicleId ?? (list.any((v) => v.id == selected) ? selected : (list.isEmpty ? null : list.first.id));

    return _panel(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Location sharing',
                  style: TextStyle(
                    color: textColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              _status(sharing.isSharing ? 'LIVE' : 'OFFLINE'),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            sharing.isSharing
                ? 'Your location is being shared.'
                : 'Your location is not being shared.',
            style: const TextStyle(fontSize: 12, color: muted, height: 1.55),
          ),
          if (sharing.error != null) ...[
            const SizedBox(height: 6),
            Text(
              sharing.error!,
              style: const TextStyle(fontSize: 12, color: AppColors.red),
            ),
          ],
          if (list.isNotEmpty)
            DropdownButton<String>(
              isExpanded: true,
              value: vehicleId,
              items: [
                for (final v in list)
                  DropdownMenuItem(value: v.id, child: Text(v.vehicleName)),
              ],
              onChanged: sharing.isSharing || sharing.isBusy
                  ? null
                  : (id) =>
                        ref.read(selectedVehicleProvider.notifier).select(id),
            ),
          const SizedBox(height: 15),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: sharing.isSharing ? AppColors.red : navy,
                foregroundColor: Colors.white,
              ),
              onPressed: sharing.isBusy
                  ? null
                  : sharing.isSharing
                  ? controller.stop
                  : vehicleId == null
                  ? null
                  : () => controller.start(vehicleId),
              child: Text(
                sharing.isBusy
                    ? 'Please wait...'
                    : sharing.isSharing
                    ? 'Stop Sharing'
                    : 'Start Sharing Location',
              ),
            ),
          ),
        ],
      ),
      color: paleBlue,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 22),
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: navy,
          borderRadius: BorderRadius.circular(24),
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
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'GOOD TO SEE YOU',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: .72),
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.3,
                    ),
                  ),
                  const SizedBox(height: 7),
                  const Text(
                    'Driver Dashboard',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 23,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Manage your vehicle and services',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: .82),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: .13),
                borderRadius: BorderRadius.circular(17),
              ),
              child: const Icon(
                Icons.directions_bus_rounded,
                color: Colors.white,
                size: 29,
              ),
            ),
          ],
        ),
      ),
      _vehicleCard(ref.watch(myVehiclesProvider)),
      _sharingPanel(ref),
      _sectionTitle(
        'Active Services',
        action: 'See all',
        route: '/my-services',
      ),

      _servicesSection(
        ref.watch(myServicesProvider),
        ref.watch(locationSharingProvider).vehicleId,
      ),
    ],
  );
}