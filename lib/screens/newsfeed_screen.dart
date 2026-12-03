import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

// The newsfeed: a list of two posts.
// TODO: Post 1 is YOUR post. Replace 'Your Name' with your own name
// and write your own post text.
// TODO: Post 2 is by a CLASSMATE you pick. Replace "Classmate's Name"
// with their name and write their post text.

class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    this.imageAsset,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  final String? imageAsset;
}

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final List<Post> _posts = [
    // Post 1 - Your post
    Post(
      authorName: 'Arjay Postor',
      date: 'November 26, 2026',
      text: 'Love yall man',
      likes: 100,
      imageAsset: null,
    ),

    // Post 2 - Classmate's post
    Post(
      authorName: 'Lance Quinones',
      date: 'December 7, 2026',
      text: 'G Boracay lezz go!',
      likes: 420,
      imageAsset: 'assets/images/images.png',
    ),

    // Post 3
    Post(
      authorName: 'Juan Dela Cruz',
      date: 'November 27, 2026',
      text: 'Enjoying my day with friends!',
      likes: 85,
      imageAsset: null,
    ),

    // Post 4
    Post(
      authorName: 'Maria Santos',
      date: 'November 28, 2026',
      text: 'Small progress is still progress.',
      likes: 150,
      imageAsset: null,
    ),

    // Post 5
    Post(
      authorName: 'Kevin Reyes',
      date: 'November 29, 2026',
      text: 'Basketball day! Nothing beats playing with friends.',
      likes: 230,
      imageAsset: null,
    ),

    // Post 6
    Post(
      authorName: 'Angela Garcia',
      date: 'November 30, 2026',
      text: 'Stay positive and keep moving forward.',
      likes: 95,
      imageAsset: null,
    ),

    // Post 7
    Post(
      authorName: 'Mark Villanueva',
      date: 'December 1, 2026',
      text: 'Another day, another opportunity to improve.',
      likes: 178,
      imageAsset: null,
    ),

    // Post 8
    Post(
      authorName: 'Joshua Ramos',
      date: 'December 2, 2026',
      text: 'Hard work always pays off. Keep grinding!',
      likes: 310,
      imageAsset: null,
    ),

    // Post 9
    Post(
      authorName: 'Sophia Cruz',
      date: 'December 2, 2026',
      text: 'Making memories that will last forever.',
      likes: 125,
      imageAsset: null,
    ),

    // Post 10
    Post(
      authorName: 'Daniel Flores',
      date: 'December 2, 2026',
      text: 'Good things take time. Trust the process.',
      likes: 200,
      imageAsset: null,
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
          onLike: () => _likePost(index),
        );
      },
    );
  }
}
