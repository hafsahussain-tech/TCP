import 'dart:async';

import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../location/presentation/providers/location_providers.dart';
import '../../domain/entities/joined_transport_service.dart';
import '../providers/passenger_providers.dart';
import 'pickup_point_screen.dart';

class LiveMapScreen extends ConsumerStatefulWidget {
  final JoinedTransportService service;

  const LiveMapScreen({super.key, required this.service});

  @override
  ConsumerState<LiveMapScreen> createState() => _LiveMapScreenState();
}

class _LiveMapScreenState extends ConsumerState<LiveMapScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Har 5 second check karo ke location purani to nahi ho gayi
    _timer = Timer.periodic(const Duration(seconds: 5), (_) {
      ref.invalidate(myJoinedServicesProvider);
      setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.service.serviceName),
        actions: [
          IconButton(
            tooltip: 'Pickup point',
            icon: const Icon(Icons.add_location_alt_outlined),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => PickupPointScreen(service: widget.service),
              ),
            ),
          ),
        ],
      ),
      body: _body(),
    );
  }

  Widget _body() {
    var status = widget.service.serviceStatus;
    final list =
        ref.watch(myJoinedServicesProvider).value ??
        const <JoinedTransportService>[];
    for (final s in list) {
      if (s.id == widget.service.id) status = s.serviceStatus;
    }

    if (status == 'paused') {
      return _message('PAUSED BY DRIVER');
    }

    final location = ref.watch(liveLocationProvider(widget.service.vehicleId));

    return location.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (_, _) => _message('Could not load live location.'),
      data: (point) {
        if (point == null) return _message('DRIVER OFFLINE');

        final age = DateTime.now().difference(point.recordedAt);
        if (age.inSeconds > 30) {
          final time = TimeOfDay.fromDateTime(point.recordedAt.toLocal())
              .format(context);
          return _message('LOCATION UNAVAILABLE\nLast update: $time');
        }

        return Column(
          children: [
            _etaBar(),
            Expanded(
              child: _LiveMap(
                position: LatLng(point.latitude, point.longitude),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _etaBar() {
    final eta = ref.watch(membershipEtaProvider(widget.service.id)).value;
    var text = 'ETA not available yet';

    if (eta != null) {
      final calculated = DateTime.parse(eta['calculated_at'] as String);
      if (DateTime.now().difference(calculated).inMinutes < 3) {
        final minutes = ((eta['duration_seconds'] as int) / 60).ceil();
        final km = (eta['distance_m'] as num) / 1000;
        text =
            'Arriving in about $minutes min • '
            '${km.toStringAsFixed(1)} km (estimate)';
      }
    }

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontWeight: FontWeight.w800,
          color: AppColors.navy,
        ),
      ),
    );
  }

  Widget _message(String text) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontWeight: FontWeight.w800,
          color: AppColors.secondaryText,
        ),
      ),
    ),
  );
}

class _LiveMap extends StatefulWidget {
  final LatLng position;

  const _LiveMap({required this.position});

  @override
  State<_LiveMap> createState() => _LiveMapState();
}

class _LiveMapState extends State<_LiveMap> {
  final _controller = MapController();

  @override
  void didUpdateWidget(_LiveMap oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.position != widget.position) {
      // Van ke saath map bhi move ho
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _controller.move(widget.position, _controller.camera.zoom);
        }
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FlutterMap(
      mapController: _controller,
      options: MapOptions(initialCenter: widget.position, initialZoom: 16),
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.example.tcp', // apna applicationId likho
        ),
        MarkerLayer(
          markers: [
            Marker(
              point: widget.position,
              width: 44,
              height: 44,
              child: const Icon(
                Icons.directions_bus,
                color: AppColors.navy,
                size: 40,
              ),
            ),
          ],
        ),
        SimpleAttributionLayer.singleLink(text: '© OpenStreetMap contributors'),
      ],
    );
  }
}
