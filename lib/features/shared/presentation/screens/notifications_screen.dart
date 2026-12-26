import 'package:material_ui/material_ui.dart';
import 'package:tcp/app/theme/app_colors.dart';
import 'package:tcp/core/widgets/app_success_dialog.dart';

class _LocalNotification {
  final String title;
  final String message;
  final String time;
  final IconData icon;
  final Color backgroundColor;
  bool isRead = false;

  _LocalNotification({
    required this.title,
    required this.message,
    required this.time,
    required this.icon,
    required this.backgroundColor,
  });
}

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final List<_LocalNotification> _notifications = [
    _LocalNotification(
      title: 'Morning Route is now live',
      message: 'Your driver started sharing location.',
      time: '2 min ago',
      icon: Icons.play_arrow_rounded,
      backgroundColor: AppColors.lightBlue,
    ),
    _LocalNotification(
      title: 'Arriving soon',
      message: 'Your pickup is about 10 minutes away (estimate).',
      time: '5 min ago',
      icon: Icons.access_time_rounded,
      backgroundColor: AppColors.lightBlue,
    ),
    _LocalNotification(
      title: 'Evening Route paused',
      message: 'Your driver paused this service.',
      time: '1 h ago',
      icon: Icons.pause_rounded,
      backgroundColor: AppColors.warningBackground,
    ),
    _LocalNotification(
      title: 'Access removed',
      message: 'Your access to Weekend Route was removed.',
      time: 'Yesterday',
      icon: Icons.lock_outline_rounded,
      backgroundColor: AppColors.errorBackground,
    ),
  ];

  int get _unreadCount => _notifications.where((item) => !item.isRead).length;

  Widget _card(Widget child) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _heading(String title, {String? subtitle}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: AppColors.navy,
              fontSize: 23,
              fontWeight: FontWeight.w800,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 5),
            Text(
              subtitle,
              style: const TextStyle(
                color: AppColors.secondaryText,
                fontSize: 13,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _clearAllNotifications() async {
    if (_notifications.isEmpty) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Clear all notifications?'),
        content: const Text(
          'This will remove all notifications from this screen.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Clear All'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      setState(_notifications.clear);

      await AppSuccessDialog.show(
        context,
        title: 'Notifications Cleared',
        message: 'All notifications have been cleared successfully.',
      );
    }
  }

  void _markAllRead() {
    setState(() {
      for (final item in _notifications) {
        item.isRead = true;
      }
    });
  }

  Widget _notificationCard(_LocalNotification item) {
    return _card(
      InkWell(
        onTap: () {
          if (!item.isRead) {
            setState(() => item.isRead = true);
          }
        },
        borderRadius: BorderRadius.circular(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 23,
              backgroundColor: item.backgroundColor,
              child: Icon(item.icon, color: AppColors.navy, size: 21),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          item.title,
                          style: TextStyle(
                            color: AppColors.text,
                            fontWeight: item.isRead
                                ? FontWeight.w600
                                : FontWeight.w800,
                            fontSize: 13,
                          ),
                        ),
                      ),
                      if (!item.isRead)
                        Container(
                          width: 9,
                          height: 9,
                          margin: const EdgeInsets.only(left: 6, top: 5),
                          decoration: const BoxDecoration(
                            color: AppColors.blue,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    item.message,
                    style: const TextStyle(
                      color: AppColors.secondaryText,
                      fontSize: 12,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Row(
                    children: [
                      Text(
                        item.time,
                        style: const TextStyle(
                          color: AppColors.secondaryText,
                          fontSize: 10,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        item.isRead ? 'Read' : 'Tap to mark read',
                        style: TextStyle(
                          color: item.isRead
                              ? AppColors.secondaryText
                              : AppColors.blue,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _emptyState() {
    return _card(
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 28),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: const BoxDecoration(
                color: AppColors.lightBlue,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.notifications_off_outlined,
                size: 34,
                color: AppColors.navy,
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'You are all caught up!',
              style: TextStyle(
                color: AppColors.text,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'New notifications will appear here.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.secondaryText, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final unreadCount = _unreadCount;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _heading(
          'Notifications',
          subtitle: 'Stay updated about your routes and account.',
        ),
        _card(
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Your activity',
                      style: TextStyle(
                        color: AppColors.text,
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      unreadCount == 0
                          ? 'You are all caught up.'
                          : '$unreadCount unread notification${unreadCount == 1 ? '' : 's'}',
                      style: const TextStyle(
                        color: AppColors.secondaryText,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: AppColors.lightBlue,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '$unreadCount unread',
                  style: const TextStyle(
                    color: AppColors.navy,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (_notifications.isNotEmpty) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton.icon(
                onPressed: unreadCount == 0 ? null : _markAllRead,
                icon: const Icon(Icons.done_all_rounded, size: 18),
                label: const Text('Mark all read'),
              ),
              TextButton.icon(
                onPressed: _clearAllNotifications,
                icon: const Icon(Icons.delete_outline_rounded, size: 18),
                label: const Text('Clear all'),
                style: TextButton.styleFrom(foregroundColor: AppColors.red),
              ),
            ],
          ),
          for (final item in _notifications) _notificationCard(item),
        ] else
          _emptyState(),
        const SizedBox(height: 8),
        const Text(
          'These are local preview notifications. Live notifications will be connected with the backend later.',
          style: TextStyle(
            color: AppColors.secondaryText,
            fontSize: 11,
            height: 1.5,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
