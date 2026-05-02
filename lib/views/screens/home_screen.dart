import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/tweet_controller.dart';
import '../../controllers/notification_controller.dart';
import '../widgets/tweet_card.dart';
import '../widgets/suggested_users_widget.dart';
import 'compose_tweet_screen.dart';
import 'notifications_screen.dart';
import 'search_screen.dart';
import 'bookmarks_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TweetController>().fetchTimeline();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: const [
          _FeedTab(),
          SearchScreen(),
          NotificationsScreen(),
          BookmarksScreen(),
        ],
      ),
      bottomNavigationBar: Consumer<NotificationController>(
        builder: (_, notifCtrl, __) => NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (i) => setState(() => _selectedIndex = i),
          destinations: [
            const NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home',
            ),
            const NavigationDestination(
              icon: Icon(Icons.search),
              label: 'Search',
            ),
            NavigationDestination(
              icon: Badge(
                isLabelVisible: notifCtrl.unreadCount > 0,
                label: Text('${notifCtrl.unreadCount}'),
                child: const Icon(Icons.notifications_outlined),
              ),
              selectedIcon: const Icon(Icons.notifications),
              label: 'Notifications',
            ),
            const NavigationDestination(
              icon: Icon(Icons.bookmark_outlined),
              selectedIcon: Icon(Icons.bookmark),
              label: 'Bookmarks',
            ),
          ],
        ),
      ),
      floatingActionButton: _selectedIndex == 0
          ? FloatingActionButton(
              backgroundColor: const Color(0xFF1DA1F2),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ComposeTweetScreen()),
              ),
              child: const Icon(Icons.edit, color: Colors.white),
            )
          : null,
    );
  }
}

class _FeedTab extends StatelessWidget {
  const _FeedTab();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Icon(Icons.flutter_dash, color: Color(0xFF1DA1F2), size: 30),
        centerTitle: true,
        actions: [
          Consumer<NotificationController>(
            builder: (_, __, ___) => IconButton(
              icon: const Icon(Icons.person_outlined),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ProfileScreen(userId: '1')),
              ),
            ),
          ),
        ],
      ),
      body: Consumer<TweetController>(
        builder: (_, tweetCtrl, __) {
          if (tweetCtrl.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          return RefreshIndicator(
            onRefresh: () => tweetCtrl.fetchTimeline(),
            child: CustomScrollView(
              slivers: [
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: SuggestedUsersWidget(),
                  ),
                ),
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (_, i) => TweetCard(tweet: tweetCtrl.tweets[i]),
                    childCount: tweetCtrl.tweets.length,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
