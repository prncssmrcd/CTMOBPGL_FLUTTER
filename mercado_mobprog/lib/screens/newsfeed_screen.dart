import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

// The newsfeed: a list of two posts.
// Post 1 is Princess Nicole Mercado's post.
// Post 2 is a fictional classmate post created for this activity.

class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    this.avatarAsset,
    this.imageAsset,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  final String? avatarAsset;
  final String? imageAsset;
}

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final List<Post> _posts = [
    Post(
      authorName: 'Princess Nicole Mercado',
      date: 'November 23, 2026',
      text: 'I am learning how to structure a Flutter application using reusable widgets!',
      likes: 100,
      avatarAsset: 'assets/images/princess.png',
    ),
    Post(
      // Fictional classmate created for the sample post.
      authorName: 'Sofiya Reyes',
      date: 'November 24, 2026',
      text: 'Building a simple Facebook-style feed with Flutter!',
      likes: 200,
      avatarAsset: 'assets/images/sofiya.png',
      // TODO: Add an image file named post_image.png to assets/images/,
      // or change this path to your own image. If the file is missing,
      // the card shows a grey placeholder instead of crashing.
      imageAsset: 'assets/images/post_image.png',
    ),
  ];

  void _likePost(int index) {
    // setState rebuilds the card so the new like count becomes visible.
    setState(() => _posts[index].likes += 1);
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
          avatarAsset: post.avatarAsset,
          imageAsset: post.imageAsset,
          onLike: () => _likePost(index),
        );
      },
    );
  }
}
