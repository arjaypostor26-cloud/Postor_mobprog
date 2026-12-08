import 'package:flutter/material.dart';
import '../widgets/post_card.dart';

class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    this.imageAsset,
    this.imageUrl,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  final String? imageAsset;
  final String? imageUrl;
}

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final List<Post> _posts = [
    Post(
      authorName: 'Arjay Postor',
      date: 'November 26, 2026',
      text: 'Love yall man',
      likes: 100,
    ),
    Post(
      authorName: 'Lance Quinones',
      date: 'December 7, 2026',
      text: 'G Boracay lezz go!',
      likes: 420,
      imageAsset: 'assets/images/images.png',
    ),
    Post(
      authorName: 'Juan Dela Cruz',
      date: 'November 27, 2026',
      text: 'Enjoying my day with friends!',
      likes: 85,
    ),
    Post(
      authorName: 'Maria Santos',
      date: 'November 28, 2026',
      text: 'Small progress is still progress.',
      likes: 150,
    ),
    Post(
      authorName: 'Kevin Reyes',
      date: 'November 29, 2026',
      text: 'Basketball day! Nothing beats playing with friends.',
      likes: 230,
    ),
    Post(
      authorName: 'Angela Garcia',
      date: 'November 30, 2026',
      text: 'Stay positive and keep moving forward.',
      likes: 95,
    ),
    Post(
      authorName: 'Mark Villanueva',
      date: 'December 1, 2026',
      text: 'Another day, another opportunity to improve.',
      likes: 178,
    ),
    Post(
      authorName: 'Joshua Ramos',
      date: 'December 2, 2026',
      text: 'Hard work always pays off. Keep grinding!',
      likes: 310,
    ),
    Post(
      authorName: 'Sophia Cruz',
      date: 'December 2, 2026',
      text: 'Making memories that will last forever.',
      likes: 125,
    ),
    Post(
      authorName: 'Daniel Flores',
      date: 'December 2, 2026',
      text: 'Good things take time. Trust the process.',
      likes: 200,
      // Example network image. Replace with a valid image URL if desired.
      imageUrl: 'https://picsum.photos/800/500',
    ),
  ];

  void _likePost(int index) {
    setState(() {
      _posts[index].likes += 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];

        return NewsFeedCard(
          authorName: post.authorName,
          date: post.date,
          text: post.text,
          likes: post.likes,
          imageAsset: post.imageAsset,
          imageUrl: post.imageUrl,
          onLike: () => _likePost(index),
        );
      },
    );
  }
}
