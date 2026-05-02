import 'package:flutter/foundation.dart';
import '../models/tweet_model.dart';
import '../models/user_model.dart';

class TweetController extends ChangeNotifier {
  final List<TweetModel> _tweets = [];
  final List<TweetModel> _bookmarks = [];
  bool _isLoading = false;

  List<TweetModel> get tweets => List.unmodifiable(_tweets);
  List<TweetModel> get bookmarks => List.unmodifiable(_bookmarks);
  bool get isLoading => _isLoading;

  TweetController() {
    _loadMockTweets();
  }

  void _loadMockTweets() {
    final now = DateTime.now();
    _tweets.addAll([
      TweetModel(
        id: '1',
        userId: '2',
        userName: 'Jane Smith',
        userUsername: 'janesmith',
        userProfileImageUrl: 'https://i.pravatar.cc/150?img=2',
        content: 'Just shipped a new feature in our Flutter app! 🚀 #Flutter #MobileApp',
        createdAt: now.subtract(const Duration(minutes: 5)),
        likesCount: 42,
        retweetsCount: 12,
        repliesCount: 8,
      ),
      TweetModel(
        id: '2',
        userId: '3',
        userName: 'Tech News',
        userUsername: 'technews',
        userProfileImageUrl: 'https://i.pravatar.cc/150?img=3',
        content: 'Flutter 4.0 is expected to bring major performance improvements. Are you excited? #Flutter #Tech',
        createdAt: now.subtract(const Duration(hours: 1)),
        likesCount: 234,
        retweetsCount: 89,
        repliesCount: 45,
      ),
      TweetModel(
        id: '3',
        userId: '4',
        userName: 'Dev Community',
        userUsername: 'devcommunity',
        userProfileImageUrl: 'https://i.pravatar.cc/150?img=4',
        content: 'What\'s your preferred state management in Flutter?\n\n- Provider\n- Riverpod\n- BLoC\n- GetX\n\n#Flutter #DartLang',
        createdAt: now.subtract(const Duration(hours: 3)),
        likesCount: 512,
        retweetsCount: 201,
        repliesCount: 178,
      ),
      TweetModel(
        id: '4',
        userId: '5',
        userName: 'Alice Wonder',
        userUsername: 'alicewonder',
        userProfileImageUrl: 'https://i.pravatar.cc/150?img=6',
        content: 'Building a Twitter clone with Flutter using MVC architecture. So far so good! 💪',
        createdAt: now.subtract(const Duration(days: 1)),
        likesCount: 98,
        retweetsCount: 32,
        repliesCount: 15,
      ),
    ]);
  }

  Future<void> fetchTimeline() async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 800));
    _isLoading = false;
    notifyListeners();
  }

  Future<void> postTweet(String content, UserModel author, {List<String> imageUrls = const []}) async {
    if (content.trim().isEmpty) return;
    final tweet = TweetModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: author.id,
      userName: author.name,
      userUsername: author.username,
      userProfileImageUrl: author.profileImageUrl,
      content: content.trim(),
      imageUrls: imageUrls,
      createdAt: DateTime.now(),
    );
    _tweets.insert(0, tweet);
    notifyListeners();
  }

  void toggleLike(String tweetId) {
    final index = _tweets.indexWhere((t) => t.id == tweetId);
    if (index == -1) return;
    final tweet = _tweets[index];
    _tweets[index] = tweet.copyWith(
      isLiked: !tweet.isLiked,
      likesCount: tweet.isLiked ? tweet.likesCount - 1 : tweet.likesCount + 1,
    );
    notifyListeners();
  }

  void toggleRetweet(String tweetId) {
    final index = _tweets.indexWhere((t) => t.id == tweetId);
    if (index == -1) return;
    final tweet = _tweets[index];
    _tweets[index] = tweet.copyWith(
      isRetweeted: !tweet.isRetweeted,
      retweetsCount: tweet.isRetweeted ? tweet.retweetsCount - 1 : tweet.retweetsCount + 1,
    );
    notifyListeners();
  }

  void toggleBookmark(String tweetId) {
    final index = _tweets.indexWhere((t) => t.id == tweetId);
    if (index == -1) return;
    final tweet = _tweets[index];
    final updated = tweet.copyWith(isBookmarked: !tweet.isBookmarked);
    _tweets[index] = updated;
    if (updated.isBookmarked) {
      _bookmarks.add(updated);
    } else {
      _bookmarks.removeWhere((t) => t.id == tweetId);
    }
    notifyListeners();
  }

  void deleteTweet(String tweetId) {
    _tweets.removeWhere((t) => t.id == tweetId);
    _bookmarks.removeWhere((t) => t.id == tweetId);
    notifyListeners();
  }

  List<TweetModel> getTweetsForUser(String userId) {
    return _tweets.where((t) => t.userId == userId).toList();
  }
}
