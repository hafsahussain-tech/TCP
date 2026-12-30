import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import '../providers/passenger_providers.dart';
import 'live_map_screen.dart';

class PassengerMapTab extends ConsumerStatefulWidget {
  const PassengerMapTab({super.key});

  @override
  ConsumerState<PassengerMapTab> createState() => _PassengerMapTabState();
}

class _PassengerMapTabState extends ConsumerState<PassengerMapTab> {
  String? _selectedId;

  @override
  Widget build(BuildContext context) {
    final services = ref.watch(myJoinedServicesProvider);
    final list = services.value;

    if (list == null) {
      return Center(
        child: services.hasError
            ? const Text('Could not load your services.')
            : const CircularProgressIndicator(),
      );
    }
    if (list.isEmpty) {
      return const Center(child: Text('Join a service to see the live map.'));
    }

    var service = list.first;
    for (final s in list) {
      if (s.id == _selectedId) service = s;
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: DropdownButton<String>(
            isExpanded: true,
            value: service.id,
            items: [
              for (final s in list)
                DropdownMenuItem(value: s.id, child: Text(s.serviceName)),
            ],
            onChanged: (id) => setState(() => _selectedId = id),
          ),
        ),
        Expanded(
          child: LiveMapScreen(key: ValueKey(service.id), service: service),
        ),
      ],
    );
  }
}