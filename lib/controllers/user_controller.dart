import 'package:flutter/foundation.dart';
import '../models/user_model.dart';

class UserController extends ChangeNotifier {
  final List<UserModel> _users = [];
  final bool _isLoading = false;

  List<UserModel> get users => List.unmodifiable(_users);
  bool get isLoading => _isLoading;

  UserController() {
    _loadMockUsers();
  }

  void _loadMockUsers() {
    _users.addAll([
      UserModel(
        id: '2',
        name: 'Jane Smith',
        username: 'janesmith',
        bio: 'Flutter enthusiast & UI designer',
        profileImageUrl: 'https://i.pravatar.cc/150?img=2',
        coverImageUrl: 'https://picsum.photos/seed/jane/800/200',
        followersCount: 1200,
        followingCount: 450,
      ),
      UserModel(
        id: '3',
        name: 'Tech News',
        username: 'technews',
        bio: 'Breaking tech stories daily',
        profileImageUrl: 'https://i.pravatar.cc/150?img=3',
        coverImageUrl: 'https://picsum.photos/seed/tech/800/200',
        followersCount: 50000,
        followingCount: 120,
      ),
      UserModel(
        id: '4',
        name: 'Dev Community',
        username: 'devcommunity',
        bio: 'For developers, by developers',
        profileImageUrl: 'https://i.pravatar.cc/150?img=4',
        coverImageUrl: 'https://picsum.photos/seed/dev/800/200',
        followersCount: 30000,
        followingCount: 300,
      ),
    ]);
  }

  UserModel? getUserById(String userId) {
    try {
      return _users.firstWhere((u) => u.id == userId);
    } catch (_) {
      return null;
    }
  }

  void toggleFollow(String userId) {
    final index = _users.indexWhere((u) => u.id == userId);
    if (index == -1) return;
    final user = _users[index];
    _users[index] = user.copyWith(
      isFollowing: !user.isFollowing,
      followersCount: user.isFollowing ? user.followersCount - 1 : user.followersCount + 1,
    );
    notifyListeners();
  }

  List<UserModel> searchUsers(String query) {
    if (query.isEmpty) return [];
    final lower = query.toLowerCase();
    return _users.where((u) =>
      u.name.toLowerCase().contains(lower) ||
      u.username.toLowerCase().contains(lower)
    ).toList();
  }

  List<UserModel> getSuggestedUsers() {
    return _users.where((u) => !u.isFollowing).take(3).toList();
  }
}
