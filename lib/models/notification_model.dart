class NotificationModel {
  final String id;
  final String type; // 'like', 'retweet', 'follow', 'reply', 'mention'
  final String fromUserId;
  final String fromUserName;
  final String fromUserUsername;
  final String fromUserProfileImageUrl;
  final String? tweetId;
  final String? tweetContent;
  final DateTime createdAt;
  bool isRead;

  NotificationModel({
    required this.id,
    required this.type,
    required this.fromUserId,
    required this.fromUserName,
    required this.fromUserUsername,
    this.fromUserProfileImageUrl = '',
    this.tweetId,
    this.tweetContent,
    required this.createdAt,
    this.isRead = false,
  });

  String get message {
    switch (type) {
      case 'like':
        return '$fromUserName liked your tweet';
      case 'retweet':
        return '$fromUserName retweeted your tweet';
      case 'follow':
        return '$fromUserName followed you';
      case 'reply':
        return '$fromUserName replied to your tweet';
      case 'mention':
        return '$fromUserName mentioned you in a tweet';
      default:
        return '$fromUserName interacted with you';
    }
  }

  factory NotificationModel.fromMap(Map<String, dynamic> map) {
    return NotificationModel(
      id: map['id'] ?? '',
      type: map['type'] ?? '',
      fromUserId: map['fromUserId'] ?? '',
      fromUserName: map['fromUserName'] ?? '',
      fromUserUsername: map['fromUserUsername'] ?? '',
      fromUserProfileImageUrl: map['fromUserProfileImageUrl'] ?? '',
      tweetId: map['tweetId'],
      tweetContent: map['tweetContent'],
      createdAt: DateTime.parse(map['createdAt']),
      isRead: map['isRead'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'type': type,
      'fromUserId': fromUserId,
      'fromUserName': fromUserName,
      'fromUserUsername': fromUserUsername,
      'fromUserProfileImageUrl': fromUserProfileImageUrl,
      'tweetId': tweetId,
      'tweetContent': tweetContent,
      'createdAt': createdAt.toIso8601String(),
      'isRead': isRead,
    };
  }
}
