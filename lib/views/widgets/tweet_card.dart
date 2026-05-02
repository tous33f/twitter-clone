import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../../models/tweet_model.dart';
import '../../controllers/tweet_controller.dart';
import '../../controllers/auth_controller.dart';

class TweetCard extends StatelessWidget {
  final TweetModel tweet;
  const TweetCard({super.key, required this.tweet});

  @override
  Widget build(BuildContext context) {
    final currentUser = context.watch<AuthController>().currentUser;
    final tweetCtrl = context.read<TweetController>();
    final isOwn = currentUser?.id == tweet.userId;

    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 22,
              backgroundImage: tweet.userProfileImageUrl.isNotEmpty
                  ? NetworkImage(tweet.userProfileImageUrl)
                  : null,
              child: tweet.userProfileImageUrl.isEmpty
                  ? Text(tweet.userName[0].toUpperCase())
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(tweet.userName,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(width: 4),
                      Text('@${tweet.userUsername}',
                          style: const TextStyle(color: Colors.grey, fontSize: 13)),
                      const SizedBox(width: 4),
                      const Text('·', style: TextStyle(color: Colors.grey)),
                      const SizedBox(width: 4),
                      Text(
                        timeago.format(tweet.createdAt),
                        style: const TextStyle(color: Colors.grey, fontSize: 13),
                      ),
                      const Spacer(),
                      if (isOwn)
                        PopupMenuButton<String>(
                          icon: const Icon(Icons.more_horiz, color: Colors.grey, size: 18),
                          onSelected: (v) {
                            if (v == 'delete') tweetCtrl.deleteTweet(tweet.id);
                          },
                          itemBuilder: (_) => const [
                            PopupMenuItem(value: 'delete', child: Text('Delete')),
                          ],
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(tweet.content),
                  if (tweet.imageUrls.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(tweet.imageUrls.first,
                          fit: BoxFit.cover, height: 180, width: double.infinity),
                    ),
                  ],
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _ActionButton(
                        icon: Icons.chat_bubble_outline,
                        count: tweet.repliesCount,
                        onTap: () {},
                      ),
                      _ActionButton(
                        icon: tweet.isRetweeted
                            ? Icons.repeat
                            : Icons.repeat_outlined,
                        count: tweet.retweetsCount,
                        color: tweet.isRetweeted ? Colors.green : null,
                        onTap: () => tweetCtrl.toggleRetweet(tweet.id),
                      ),
                      _ActionButton(
                        icon: tweet.isLiked
                            ? Icons.favorite
                            : Icons.favorite_outline,
                        count: tweet.likesCount,
                        color: tweet.isLiked ? Colors.red : null,
                        onTap: () => tweetCtrl.toggleLike(tweet.id),
                      ),
                      _ActionButton(
                        icon: tweet.isBookmarked
                            ? Icons.bookmark
                            : Icons.bookmark_outline,
                        count: null,
                        color: tweet.isBookmarked
                            ? const Color(0xFF1DA1F2)
                            : null,
                        onTap: () => tweetCtrl.toggleBookmark(tweet.id),
                      ),
                    ],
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

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final int? count;
  final Color? color;
  final VoidCallback onTap;
  const _ActionButton(
      {required this.icon, this.count, this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Row(
          children: [
            Icon(icon, size: 18, color: color ?? Colors.grey),
            if (count != null) ...[
              const SizedBox(width: 4),
              Text('$count',
                  style: TextStyle(color: color ?? Colors.grey, fontSize: 13)),
            ]
          ],
        ),
      ),
    );
  }
}
