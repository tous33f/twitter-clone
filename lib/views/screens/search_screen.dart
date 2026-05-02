import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/user_controller.dart';
import '../../models/user_model.dart';
import '../widgets/tweet_card.dart';
import '../../controllers/tweet_controller.dart';
import 'profile_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _searchController = TextEditingController();
  List<UserModel> _results = [];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearch(String query) {
    final results = context.read<UserController>().searchUsers(query);
    setState(() => _results = results);
  }

  @override
  Widget build(BuildContext context) {
    final tweetCtrl = context.watch<TweetController>();
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _searchController,
          decoration: InputDecoration(
            hintText: 'Search Twitter',
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: Colors.grey.shade200,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(vertical: 0),
          ),
          onChanged: _onSearch,
        ),
      ),
      body: _searchController.text.isEmpty
          ? _buildExplore(tweetCtrl)
          : _buildResults(),
    );
  }

  Widget _buildExplore(TweetController tweetCtrl) {
    return ListView(
      children: [
        const Padding(
          padding: EdgeInsets.all(16),
          child: Text('Trending',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),
        ...List.generate(
          tweetCtrl.tweets.length,
          (i) => TweetCard(tweet: tweetCtrl.tweets[i]),
        ),
      ],
    );
  }

  Widget _buildResults() {
    if (_results.isEmpty) {
      return const Center(child: Text('No users found'));
    }
    return ListView.separated(
      itemCount: _results.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (_, i) {
        final user = _results[i];
        return ListTile(
          leading: CircleAvatar(
            backgroundImage: user.profileImageUrl.isNotEmpty
                ? NetworkImage(user.profileImageUrl)
                : null,
            child: user.profileImageUrl.isEmpty
                ? Text(user.name[0].toUpperCase())
                : null,
          ),
          title: Text(user.name,
              style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text('@${user.username}'),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => ProfileScreen(userId: user.id)),
          ),
        );
      },
    );
  }
}
