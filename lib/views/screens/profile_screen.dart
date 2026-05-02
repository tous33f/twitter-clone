import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/user_controller.dart';
import '../../controllers/tweet_controller.dart';
import '../../controllers/auth_controller.dart';
import '../widgets/tweet_card.dart';

class ProfileScreen extends StatelessWidget {
  final String userId;
  const ProfileScreen({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    final userCtrl = context.watch<UserController>();
    final tweetCtrl = context.watch<TweetController>();
    final currentUser = context.watch<AuthController>().currentUser;

    final isOwn = currentUser?.id == userId;
    final user = isOwn ? currentUser : userCtrl.getUserById(userId);
    final userTweets = tweetCtrl.getTweetsForUser(userId);

    if (user == null) {
      return const Scaffold(body: Center(child: Text('User not found')));
    }

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 180,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  user.coverImageUrl.isNotEmpty
                      ? Image.network(user.coverImageUrl, fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) =>
                              Container(color: const Color(0xFF1DA1F2)))
                      : Container(color: const Color(0xFF1DA1F2)),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      CircleAvatar(
                        radius: 36,
                        backgroundImage: user.profileImageUrl.isNotEmpty
                            ? NetworkImage(user.profileImageUrl)
                            : null,
                        child: user.profileImageUrl.isEmpty
                            ? Text(user.name[0].toUpperCase(),
                                style: const TextStyle(fontSize: 24))
                            : null,
                      ),
                      if (!isOwn)
                        ElevatedButton(
                          onPressed: () => userCtrl.toggleFollow(userId),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: user.isFollowing
                                ? Colors.transparent
                                : const Color(0xFF1DA1F2),
                            foregroundColor: user.isFollowing
                                ? Colors.black
                                : Colors.white,
                            side: user.isFollowing
                                ? const BorderSide(color: Colors.grey)
                                : BorderSide.none,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20)),
                          ),
                          child: Text(
                              user.isFollowing ? 'Following' : 'Follow'),
                        ),
                      if (isOwn)
                        OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20)),
                          ),
                          child: const Text('Edit profile'),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(user.name,
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold)),
                  Text('@${user.username}',
                      style: const TextStyle(color: Colors.grey)),
                  if (user.bio.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(user.bio),
                  ],
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Text('${user.followingCount}',
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      const Text(' Following  ',
                          style: TextStyle(color: Colors.grey)),
                      Text('${user.followersCount}',
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      const Text(' Followers',
                          style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                  const Divider(height: 24),
                  Text('Tweets (${userTweets.length})',
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (_, i) => TweetCard(tweet: userTweets[i]),
              childCount: userTweets.length,
            ),
          ),
          if (userTweets.isEmpty)
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Center(
                  child: Text('No tweets yet',
                      style: TextStyle(color: Colors.grey)),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
