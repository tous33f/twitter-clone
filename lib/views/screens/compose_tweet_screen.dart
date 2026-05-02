import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/tweet_controller.dart';

class ComposeTweetScreen extends StatefulWidget {
  const ComposeTweetScreen({super.key});

  @override
  State<ComposeTweetScreen> createState() => _ComposeTweetScreenState();
}

class _ComposeTweetScreenState extends State<ComposeTweetScreen> {
  final _controller = TextEditingController();
  static const _maxLength = 280;

  int get _remaining => _maxLength - _controller.text.length;
  bool get _canTweet => _controller.text.trim().isNotEmpty && _remaining >= 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _post() async {
    final auth = context.read<AuthController>();
    final tweetCtrl = context.read<TweetController>();
    if (auth.currentUser == null) return;
    await tweetCtrl.postTweet(_controller.text, auth.currentUser!);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthController>().currentUser;
    return Scaffold(
      appBar: AppBar(
        leading: TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: ElevatedButton(
              onPressed: _canTweet ? _post : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1DA1F2),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
              ),
              child: const Text('Tweet'),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundImage: user?.profileImageUrl.isNotEmpty == true
                      ? NetworkImage(user!.profileImageUrl)
                      : null,
                  child: user?.profileImageUrl.isEmpty != false
                      ? Text(user?.name[0].toUpperCase() ?? 'U')
                      : null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _controller,
                    maxLines: null,
                    maxLength: _maxLength,
                    autofocus: true,
                    decoration: const InputDecoration(
                      hintText: "What's happening?",
                      border: InputBorder.none,
                      counterText: '',
                    ),
                    style: const TextStyle(fontSize: 18),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
              ],
            ),
            const Spacer(),
            Row(
              children: [
                const Icon(Icons.image_outlined, color: Color(0xFF1DA1F2)),
                const SizedBox(width: 16),
                const Icon(Icons.gif_outlined, color: Color(0xFF1DA1F2)),
                const SizedBox(width: 16),
                const Icon(Icons.poll_outlined, color: Color(0xFF1DA1F2)),
                const SizedBox(width: 16),
                const Icon(Icons.emoji_emotions_outlined, color: Color(0xFF1DA1F2)),
                const Spacer(),
                Text(
                  '$_remaining',
                  style: TextStyle(
                    color: _remaining < 20
                        ? (_remaining < 0 ? Colors.red : Colors.orange)
                        : Colors.grey,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
