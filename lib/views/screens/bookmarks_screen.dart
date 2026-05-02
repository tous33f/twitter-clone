import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/tweet_controller.dart';
import '../widgets/tweet_card.dart';

class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bookmarks',
            style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Consumer<TweetController>(
        builder: (_, ctrl, __) {
          if (ctrl.bookmarks.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.bookmark_outlined, size: 60, color: Colors.grey),
                  SizedBox(height: 12),
                  Text('No bookmarks yet',
                      style: TextStyle(color: Colors.grey, fontSize: 16)),
                ],
              ),
            );
          }
          return ListView.separated(
            itemCount: ctrl.bookmarks.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (_, i) => TweetCard(tweet: ctrl.bookmarks[i]),
          );
        },
      ),
    );
  }
}
