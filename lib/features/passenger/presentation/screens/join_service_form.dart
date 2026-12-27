import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/services/supabase_provider.dart';
import '../providers/passenger_providers.dart';

class JoinServiceForm extends ConsumerStatefulWidget {
  final Widget header;
  const JoinServiceForm({super.key, required this.header});

  @override
  ConsumerState<JoinServiceForm> createState() => _JoinServiceFormState();
}

class _JoinServiceFormState extends ConsumerState<JoinServiceForm> {
  final _code = TextEditingController();
  bool _joining = false;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  void _show(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _join() async {
    final code = _code.text.trim();
    if (code.isEmpty) {
      _show('Please enter a service code.');
      return;
    }

    final user = ref.read(supabaseClientProvider).auth.currentUser;
    if (user == null) return;

    setState(() => _joining = true);
    try {
      final service = await ref
          .read(joinServiceUseCaseProvider)
          .call(user.id, code);
      if (!mounted) return;

      await showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text('You joined ${service.serviceName}'),
          content: Text(
            'Vehicle: ${service.vehicleName}\n'
            'Driver: ${service.driverName}',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Done'),
            ),
          ],
        ),
      );
      if (mounted) context.go('/passenger-home');
    } on AppException catch (e) {
      if (mounted) _show(e.message);
    } catch (_) {
      if (mounted) _show('Something went wrong. Check your internet.');
    } finally {
      if (mounted) setState(() => _joining = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        widget.header,
        TextField(
          controller: _code,
          textCapitalization: TextCapitalization.characters,
          decoration: const InputDecoration(
            labelText: 'Service code',
            hintText: 'e.g. TCP-1A2B3C4D',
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
            onPressed: _joining ? null : _join,
            child: Text(_joining ? 'Joining...' : 'Join Service'),
          ),
        ),
      ],
    );
  }
}