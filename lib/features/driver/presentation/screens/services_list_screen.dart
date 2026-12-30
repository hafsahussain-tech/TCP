import 'package:material_ui/material_ui.dart';
import 'package:tcp/app/theme/app_colors.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tcp/features/driver/presentation/providers/driver_providers.dart';

class ServicesListScreen extends ConsumerWidget {
  final ValueChanged<String> onNavigate;

  const ServicesListScreen({super.key, required this.onNavigate});

  static const Color green = AppColors.navy;
  static const Color mint = AppColors.lightBlue;
  static const Color text = AppColors.text;
  static const Color muted = AppColors.secondaryText;
  static const Color border = AppColors.border;
  static const Color amber = AppColors.amber;

  Widget _card(Widget child) {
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
        color: Colors.white,
        borderRadius: BorderRadius.circular(19),
        clipBehavior: Clip.antiAlias,
        child: Padding(padding: const EdgeInsets.all(16), child: child),
      ),
    );
  }

  Widget _statusPill(String value) {
    final v = value.toUpperCase();

    final Color color = v.contains('LIVE')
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
          Icon(Icons.circle, size: 7, color: color),
          const SizedBox(width: 5),
          Text(
            value.toUpperCase(),
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _serviceCard(
    String name,
    String code,
    String status,
    String passengers,
    Widget footer,
  ) {
    return _card(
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
              _statusPill(status),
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
          footer,
        ],
      ),
    );
  }

  Widget _primaryButton(String label, String route) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: green,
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
  Widget build(BuildContext context, WidgetRef ref) {
    final services = ref.watch(myServicesProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _screenHeader(
          'My Services',
          'Manage your routes and passenger services',
          Icons.route_rounded,
        ),
        services.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => Column(
            children: [
              Text('Could not load services: $error'),
              TextButton(
                onPressed: () => ref.invalidate(myServicesProvider),
                child: const Text('Retry'),
              ),
            ],
          ),
          data: (list) => list.isEmpty
              ? _card(const Text('No service yet. Create your first one.'))
              : Column(
                  children: [
                    for (final s in list)
                      _serviceCard(
                        s.serviceName,
                        s.joinCode,
                        s.isActive ? 'ENABLED' : 'PAUSED',
                        '',
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text('Share with this service'),
                          value: s.isActive,
                          onChanged: (on) async {
                            final messenger = ScaffoldMessenger.of(context);
                            try {
                              await ref
                                  .read(pauseSharingUseCaseProvider)
                                  .call(s.id, paused: !on);
                              if (context.mounted) {
                                ref.invalidate(myServicesProvider);
                              }
                            } catch (_) {
                              messenger.showSnackBar(
                                const SnackBar(
                                  content: Text('Could not update service.'),
                                ),
                              );
                            }
                          },
                        ),
                      ),
                  ],
                ),
        ),
        _primaryButton('Create Service', '/create-service'),
      ],
    );
  }
}