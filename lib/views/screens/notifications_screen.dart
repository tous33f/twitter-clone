import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/notification_controller.dart';
import '../widgets/notification_tile.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications',
            style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          Consumer<NotificationController>(
            builder: (_, ctrl, __) => ctrl.unreadCount > 0
                ? TextButton(
                    onPressed: ctrl.markAllAsRead,
                    child: const Text('Mark all read',
                        style: TextStyle(color: Color(0xFF1DA1F2))),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
      body: Consumer<NotificationController>(
        builder: (_, ctrl, __) {
          if (ctrl.notifications.isEmpty) {
            return const Center(
              child: Text('No notifications yet',
                  style: TextStyle(color: Colors.grey)),
            );
          }
          return ListView.separated(
            itemCount: ctrl.notifications.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (_, i) =>
                NotificationTile(notification: ctrl.notifications[i]),
          );
        },
      ),
    );
  }
}
