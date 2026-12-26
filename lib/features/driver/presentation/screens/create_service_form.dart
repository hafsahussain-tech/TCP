import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/app_success_dialog.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/errors/app_exception.dart';
import '../providers/driver_providers.dart';

class CreateServiceForm extends ConsumerStatefulWidget {
  final Widget header;
  const CreateServiceForm({super.key, required this.header});

  @override
  ConsumerState<CreateServiceForm> createState() => _CreateServiceFormState();
}

class _CreateServiceFormState extends ConsumerState<CreateServiceForm> {
  final _name = TextEditingController();
  final _route = TextEditingController();

  String? _vehicleId;
  String _serviceType = 'Morning';
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    _route.dispose();
    super.dispose();
  }

  void _show(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _save(String vehicleId) async {
    if (_name.text.trim().isEmpty) {
      _show('Please enter a service name.');
      return;
    }

    setState(() => _saving = true);

    try {
      final service = await ref
          .read(createServiceUseCaseProvider)
          .call(vehicleId: vehicleId, serviceName: _name.text);

      if (!mounted) return;

      await AppSuccessDialog.show(
        context,
        title: 'Service Created',
        message: 'Your service is ready. Share this join code with passengers.',
        content: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.paleBlue,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.lightBlue),
          ),
          child: SelectableText(
            service.joinCode,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.navy,
              fontSize: 22,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
        ),
        actions: [
          TextButton.icon(
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: service.joinCode));
            },
            icon: const Icon(Icons.copy),
            label: const Text('Copy Code'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Done'),
          ),
        ],
      );

      if (mounted) context.go('/my-services');
    } on AppException catch (e) {
      if (mounted) _show(e.message);
    } catch (_) {
      if (mounted) _show('Something went wrong. Check your internet.');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final vehicles = ref.watch(myVehiclesProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        widget.header,
        vehicles.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => Text('Could not load vehicles: $error'),
          data: (list) {
            if (list.isEmpty) {
              return TextButton(
                onPressed: () => context.go('/create-vehicle'),
                child: const Text('Add a vehicle first'),
              );
            }

            final selected = _vehicleId ?? list.first.id;

            return Column(
              children: [
                DropdownButtonFormField<String>(
                  initialValue: selected,
                  isExpanded: true,
                  decoration: const InputDecoration(labelText: 'Vehicle'),
                  items: [
                    for (final v in list)
                      DropdownMenuItem(
                        value: v.id,
                        child: Text(
                          '${v.vehicleName} - ${v.registrationNumber}',
                        ),
                      ),
                  ],
                  onChanged: (value) => setState(() => _vehicleId = value),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: _name,
                  decoration: const InputDecoration(
                    labelText: 'Service Name',
                    hintText: 'e.g. Morning Route',
                  ),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: _route,
                  decoration: const InputDecoration(
                    labelText: 'Route',
                    hintText: 'e.g. Lyari to University',
                  ),
                ),
                const SizedBox(height: 15),
                DropdownButtonFormField<String>(
                  initialValue: _serviceType,
                  isExpanded: true,
                  decoration: const InputDecoration(labelText: 'Service Type'),
                  items: const [
                    DropdownMenuItem(value: 'Morning', child: Text('Morning')),
                    DropdownMenuItem(value: 'Evening', child: Text('Evening')),
                    DropdownMenuItem(
                      value: 'Full Day',
                      child: Text('Full Day'),
                    ),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _serviceType = value);
                    }
                  },
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.navy,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: _saving ? null : () => _save(selected),
                    child: Text(_saving ? 'Saving...' : 'Create Service'),
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}
