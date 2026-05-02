import 'package:flutter/foundation.dart';
import '../models/user_model.dart';

class AuthController extends ChangeNotifier {
  UserModel? _currentUser;
  bool _isLoading = false;
  String? _errorMessage;

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isLoggedIn => _currentUser != null;

  Future<bool> login(String email, String password) async {
    _setLoading(true);
    _errorMessage = null;
    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));
      if (email.isNotEmpty && password.length >= 6) {
        _currentUser = UserModel(
          id: '1',
          name: 'John Doe',
          username: 'johndoe',
          bio: 'Flutter developer | Twitter clone enthusiast',
          profileImageUrl: 'https://i.pravatar.cc/150?img=1',
          coverImageUrl: 'https://picsum.photos/800/200',
          followersCount: 120,
          followingCount: 89,
        );
        notifyListeners();
        return true;
      } else {
        _errorMessage = 'Invalid email or password';
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'Login failed. Please try again.';
      notifyListeners();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> register(String name, String username, String email, String password) async {
    _setLoading(true);
    _errorMessage = null;
    try {
      await Future.delayed(const Duration(seconds: 1));
      _currentUser = UserModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        username: username,
        profileImageUrl: 'https://i.pravatar.cc/150?img=5',
        coverImageUrl: 'https://picsum.photos/800/200',
      );
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Registration failed. Please try again.';
      notifyListeners();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
