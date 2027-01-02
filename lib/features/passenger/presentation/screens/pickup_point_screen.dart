import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/errors/app_exception.dart';
import '../../domain/entities/joined_transport_service.dart';
import '../../domain/entities/pickup_preference.dart';
import '../providers/passenger_providers.dart';

class PickupPointScreen extends ConsumerStatefulWidget {
  final JoinedTransportService service;

  const PickupPointScreen({super.key, required this.service});

  @override
  ConsumerState<PickupPointScreen> createState() => _PickupPointScreenState();
}

class _PickupPointScreenState extends ConsumerState<PickupPointScreen> {
  final _label = TextEditingController();
  int _minutes = 10;
  bool _alertOn = true;
  LatLng? _point;
  bool _loading = true;
  bool _saving = false;
  String? _loadError;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _label.dispose();
    super.dispose();
  }

  // Pehle se saved point ho to wo dikhao
  Future<void> _load() async {
    try {
      final saved = await ref
          .read(getPickupPreferenceUseCaseProvider)
          .call(widget.service.id);
      if (!mounted) return;
      setState(() {
        if (saved != null) {
          _point = LatLng(saved.latitude, saved.longitude);
          _label.text = saved.pickupAddress;
          _minutes = saved.etaAlertMinutes;
          _alertOn = saved.alertEnabled;
        }
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loadError = 'Could not load pickup point. Go back and try again.';
        _loading = false;
      });
    }
  }

  Future<void> _save() async {
    final point = _point;
    if (point == null) return;
    setState(() => _saving = true);
    final messenger = ScaffoldMessenger.of(context);

    try {
      await ref.read(updatePickupPreferenceUseCaseProvider).call(
            PickupPreference(
              membershipId: widget.service.id,
              pickupAddress: _label.text.trim(),
              latitude: point.latitude,
              longitude: point.longitude,
              etaAlertMinutes: _minutes,
              alertEnabled: _alertOn,
            ),
          );
      messenger.showSnackBar(
        const SnackBar(content: Text('Pickup point saved.')),
      );
      if (mounted) Navigator.of(context).pop();
    } on AppException catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(e.message)));
      if (mounted) setState(() => _saving = false);
    } catch (_) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Could not save. Check your internet.')),
      );
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pickup Point')),
      body: _body(),
    );
  }

  Widget _body() {
    if (_loading) return const Center(child: CircularProgressIndicator());
    if (_loadError != null) return Center(child: Text(_loadError!));

    final point = _point;

    return SafeArea(
      child: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(12),
            child: Text('Map par apne stop ki jagah tap karo.'),
          ),
          Expanded(
            child: FlutterMap(
              options: MapOptions(
                // Saved point nahi hai to Karachi se shuru
                initialCenter: point ?? const LatLng(24.8607, 67.0011),
                initialZoom: point == null ? 12 : 16,
                onTap: (_, tapped) => setState(() => _point = tapped),
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.example.tcp',
                ),
                if (point != null)
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: point,
                        width: 44,
                        height: 44,
                        alignment: Alignment.topCenter,
                        child: const Icon(
                          Icons.location_pin,
                          color: AppColors.navy,
                          size: 44,
                        ),
                      ),
                    ],
                  ),
                SimpleAttributionLayer.singleLink(
                  text: '© OpenStreetMap contributors',
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  controller: _label,
                  decoration: const InputDecoration(
                    labelText: 'Stop name (e.g. Home, School gate)',
                  ),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Arrival alert'),
                  value: _alertOn,
                  onChanged: (value) => setState(() => _alertOn = value),
                ),
                if (_alertOn)
                  Wrap(
                    spacing: 8,
                    children: [
                      for (final m in const [5, 10, 15])
                        ChoiceChip(
                          label: Text('$m min'),
                          selected: _minutes == m,
                          onSelected: (_) => setState(() => _minutes = m),
                        ),
                    ],
                  ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: point == null || _saving ? null : _save,
                    child: Text(_saving ? 'Saving...' : 'Save Pickup Point'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}