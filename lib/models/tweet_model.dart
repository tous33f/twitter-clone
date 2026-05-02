class TweetModel {
  final String id;
  final String userId;
  final String userName;
  final String userUsername;
  final String userProfileImageUrl;
  final String content;
  final List<String> imageUrls;
  final DateTime createdAt;
  int likesCount;
  int retweetsCount;
  int repliesCount;
  bool isLiked;
  bool isRetweeted;
  bool isBookmarked;
  final String? replyToTweetId;
  final String? retweetOfTweetId;

  TweetModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userUsername,
    this.userProfileImageUrl = '',
    required this.content,
    this.imageUrls = const [],
    required this.createdAt,
    this.likesCount = 0,
    this.retweetsCount = 0,
    this.repliesCount = 0,
    this.isLiked = false,
    this.isRetweeted = false,
    this.isBookmarked = false,
    this.replyToTweetId,
    this.retweetOfTweetId,
  });

  TweetModel copyWith({
    String? id,
    String? userId,
    String? userName,
    String? userUsername,
    String? userProfileImageUrl,
    String? content,
    List<String>? imageUrls,
    DateTime? createdAt,
    int? likesCount,
    int? retweetsCount,
    int? repliesCount,
    bool? isLiked,
    bool? isRetweeted,
    bool? isBookmarked,
    String? replyToTweetId,
    String? retweetOfTweetId,
  }) {
    return TweetModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      userUsername: userUsername ?? this.userUsername,
      userProfileImageUrl: userProfileImageUrl ?? this.userProfileImageUrl,
      content: content ?? this.content,
      imageUrls: imageUrls ?? this.imageUrls,
      createdAt: createdAt ?? this.createdAt,
      likesCount: likesCount ?? this.likesCount,
      retweetsCount: retweetsCount ?? this.retweetsCount,
      repliesCount: repliesCount ?? this.repliesCount,
      isLiked: isLiked ?? this.isLiked,
      isRetweeted: isRetweeted ?? this.isRetweeted,
      isBookmarked: isBookmarked ?? this.isBookmarked,
      replyToTweetId: replyToTweetId ?? this.replyToTweetId,
      retweetOfTweetId: retweetOfTweetId ?? this.retweetOfTweetId,
    );
  }

  factory TweetModel.fromMap(Map<String, dynamic> map) {
    return TweetModel(
      id: map['id'] ?? '',
      userId: map['userId'] ?? '',
      userName: map['userName'] ?? '',
      userUsername: map['userUsername'] ?? '',
      userProfileImageUrl: map['userProfileImageUrl'] ?? '',
      content: map['content'] ?? '',
      imageUrls: List<String>.from(map['imageUrls'] ?? []),
      createdAt: DateTime.parse(map['createdAt']),
      likesCount: map['likesCount'] ?? 0,
      retweetsCount: map['retweetsCount'] ?? 0,
      repliesCount: map['repliesCount'] ?? 0,
      isLiked: map['isLiked'] ?? false,
      isRetweeted: map['isRetweeted'] ?? false,
      isBookmarked: map['isBookmarked'] ?? false,
      replyToTweetId: map['replyToTweetId'],
      retweetOfTweetId: map['retweetOfTweetId'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'userName': userName,
      'userUsername': userUsername,
      'userProfileImageUrl': userProfileImageUrl,
      'content': content,
      'imageUrls': imageUrls,
      'createdAt': createdAt.toIso8601String(),
      'likesCount': likesCount,
      'retweetsCount': retweetsCount,
      'repliesCount': repliesCount,
      'isLiked': isLiked,
      'isRetweeted': isRetweeted,
      'isBookmarked': isBookmarked,
      'replyToTweetId': replyToTweetId,
      'retweetOfTweetId': retweetOfTweetId,
    };
  }
}
