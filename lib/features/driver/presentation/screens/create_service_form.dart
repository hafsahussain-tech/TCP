import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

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
  String? _vehicleId;
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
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
      final service = await ref.read(createServiceUseCaseProvider).call(
            vehicleId: vehicleId,
            serviceName: _name.text,
          );
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text('Service created'),
          content: SelectableText('Join code: ${service.joinCode}'),
          actions: [
            TextButton(
              onPressed: () => Clipboard.setData(
                ClipboardData(text: service.joinCode),
              ),
              child: const Text('Copy'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Done'),
            ),
          ],
        ),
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
                    labelText: 'Service name',
                    hintText: 'e.g. School Morning',
                  ),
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