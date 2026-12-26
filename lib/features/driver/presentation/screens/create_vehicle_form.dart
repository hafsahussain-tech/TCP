import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/app_success_dialog.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/services/supabase_provider.dart';
import '../providers/driver_providers.dart';

class CreateVehicleForm extends ConsumerStatefulWidget {
  final Widget header;
  const CreateVehicleForm({super.key, required this.header});

  @override
  ConsumerState<CreateVehicleForm> createState() => _CreateVehicleFormState();
}

class _CreateVehicleFormState extends ConsumerState<CreateVehicleForm> {
  final _name = TextEditingController();
  final _type = TextEditingController();
  final _number = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    _type.dispose();
    _number.dispose();
    super.dispose();
  }

  void _show(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _save() async {
    if (_name.text.trim().isEmpty ||
        _type.text.trim().isEmpty ||
        _number.text.trim().isEmpty) {
      _show('Please fill all fields.');
      return;
    }
    final user = ref.read(supabaseClientProvider).auth.currentUser;
    if (user == null) {
      _show('Please log in again.');
      return;
    }
    setState(() => _saving = true);
    try {
      await ref
          .read(createVehicleUseCaseProvider)
          .call(
            driverId: user.id,
            vehicleName: _name.text,
            vehicleType: _type.text,
            registrationNumber: _number.text,
          );
      if (!mounted) return;
      await AppSuccessDialog.show(
        context,
        title: 'Vehicle Saved',
        message: 'Your vehicle has been saved successfully.',
      );
      if (!mounted) return;
      context.go('/my-vehicles');
    } on AppException catch (e) {
      if (mounted) _show(e.message);
    } catch (_) {
      if (mounted) _show('Something went wrong. Check your internet.');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Widget _field(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        widget.header,
        _field('Vehicle name', _name),
        _field('Vehicle type', _type),
        _field('Registration number', _number),
        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.navy,
              foregroundColor: Colors.white,
            ),
            onPressed: _saving ? null : _save,
            child: Text(_saving ? 'Saving...' : 'Create Vehicle'),
          ),
        ),
      ],
    );
  }
}
