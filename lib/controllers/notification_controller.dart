import 'package:flutter/foundation.dart';
import '../models/notification_model.dart';

class NotificationController extends ChangeNotifier {
  final List<NotificationModel> _notifications = [];
  final bool _isLoading = false;

  List<NotificationModel> get notifications => List.unmodifiable(_notifications);
  bool get isLoading => _isLoading;
  int get unreadCount => _notifications.where((n) => !n.isRead).length;

  NotificationController() {
    _loadMockNotifications();
  }

  void _loadMockNotifications() {
    final now = DateTime.now();
    _notifications.addAll([
      NotificationModel(
        id: '1',
        type: 'like',
        fromUserId: '2',
        fromUserName: 'Jane Smith',
        fromUserUsername: 'janesmith',
        fromUserProfileImageUrl: 'https://i.pravatar.cc/150?img=2',
        tweetId: '1',
        tweetContent: 'Just shipped a new feature!',
        createdAt: now.subtract(const Duration(minutes: 10)),
      ),
      NotificationModel(
        id: '2',
        type: 'follow',
        fromUserId: '3',
        fromUserName: 'Tech News',
        fromUserUsername: 'technews',
        fromUserProfileImageUrl: 'https://i.pravatar.cc/150?img=3',
        createdAt: now.subtract(const Duration(hours: 2)),
      ),
      NotificationModel(
        id: '3',
        type: 'retweet',
        fromUserId: '4',
        fromUserName: 'Dev Community',
        fromUserUsername: 'devcommunity',
        fromUserProfileImageUrl: 'https://i.pravatar.cc/150?img=4',
        tweetId: '2',
        tweetContent: 'Flutter MVC architecture is clean',
        createdAt: now.subtract(const Duration(hours: 5)),
        isRead: true,
      ),
    ]);
  }

  void markAsRead(String notificationId) {
    final index = _notifications.indexWhere((n) => n.id == notificationId);
    if (index != -1) {
      _notifications[index].isRead = true;
      notifyListeners();
    }
  }

  void markAllAsRead() {
    for (final n in _notifications) {
      n.isRead = true;
    }
    notifyListeners();
  }
}
