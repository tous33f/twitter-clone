import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/notification_controller.dart';
import '../../models/notification_model.dart';
import 'package:timeago/timeago.dart' as timeago;

class NotificationTile extends StatelessWidget {
  final NotificationModel notification;
  const NotificationTile({super.key, required this.notification});

  IconData get _icon {
    switch (notification.type) {
      case 'like':
        return Icons.favorite;
      case 'retweet':
        return Icons.repeat;
      case 'follow':
        return Icons.person_add;
      case 'reply':
        return Icons.chat_bubble;
      case 'mention':
        return Icons.alternate_email;
      default:
        return Icons.notifications;
    }
  }

  Color get _iconColor {
    switch (notification.type) {
      case 'like':
        return Colors.red;
      case 'retweet':
        return Colors.green;
      case 'follow':
        return const Color(0xFF1DA1F2);
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final notifCtrl = context.read<NotificationController>();
    return InkWell(
      onTap: () => notifCtrl.markAsRead(notification.id),
      child: Container(
        color: notification.isRead ? null : const Color(0xFFE8F5FD),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(_icon, color: _iconColor),
            const SizedBox(width: 12),
            CircleAvatar(
              radius: 18,
              backgroundImage:
                  notification.fromUserProfileImageUrl.isNotEmpty
                      ? NetworkImage(notification.fromUserProfileImageUrl)
                      : null,
              child: notification.fromUserProfileImageUrl.isEmpty
                  ? Text(notification.fromUserName[0].toUpperCase())
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(notification.message,
                      style: const TextStyle(fontWeight: FontWeight.w500)),
                  if (notification.tweetContent != null) ...[
                    const SizedBox(height: 4),
                    Text(notification.tweetContent!,
                        style: const TextStyle(color: Colors.grey),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis),
                  ],
                  const SizedBox(height: 4),
                  Text(
                    timeago.format(notification.createdAt),
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
