import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/post_card.dart';

// The newsfeed: a dynamic list of ten posts for Lab 2A.
// Every post has its own author, date, text, and like count.
// The optional imageAsset is set only for posts that have an image.

class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    this.comments = 42,
    this.shares = 5,
    this.avatarAsset,
    this.avatarNetworkUrl,
    this.imageAsset,
    this.imageUrl,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  final int comments;
  final int shares;
  final String? avatarAsset;
  final String? avatarNetworkUrl;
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
      authorName: 'Princess Nicole Mercado',
      date: 'November 23, 2026',
      text:
          'I am learning how to structure a Flutter application using reusable widgets!',
      likes: 100,
      comments: 42,
      shares: 5,
      avatarAsset: 'assets/images/princess.png',
    ),
    Post(
      // Fictional classmate created for the sample post.
      authorName: 'Sofiya Reyes',
      date: 'November 24, 2026',
      text: 'Building a simple social-media feed with Flutter!',
      likes: 200,
      comments: 57,
      shares: 8,
      avatarAsset: 'assets/images/sofiya.png',
      // TODO: Add an image file named post_image.png to assets/images/,
      // or change this path to your own image. If the file is missing,
      // the card shows a grey placeholder instead of crashing.
      imageAsset: 'assets/images/post_image.png',
    ),
    Post(
      authorName: 'Miguel Santos',
      date: 'November 25, 2026',
      text: 'Small progress is still progress. Keep building!',
      likes: 85,
      comments: 19,
      shares: 3,
      avatarAsset: 'assets/images/sofiya.png',
    ),
    Post(
      authorName: 'Andrea Cruz',
      date: 'November 26, 2026',
      text: 'Today I practiced reusable Flutter widgets.',
      likes: 64,
      comments: 12,
      shares: 2,
      avatarAsset: 'assets/images/princess.png',
    ),
    Post(
      authorName: 'Liam Garcia',
      date: 'November 27, 2026',
      text: 'A clean folder structure makes projects easier to understand.',
      likes: 112,
      comments: 36,
      shares: 7,
      avatarAsset: 'assets/images/sofiya.png',
      imageAsset: 'assets/images/post_image.png',
    ),
    Post(
      authorName: 'Bea Villanueva',
      date: 'November 28, 2026',
      text: 'Learning how ListView.builder creates dynamic content.',
      likes: 73,
      comments: 24,
      shares: 4,
      avatarAsset: 'assets/images/princess.png',
    ),
    Post(
      authorName: 'Noah Mendoza',
      date: 'November 29, 2026',
      text: 'Notifications make a social media app feel more interactive.',
      likes: 91,
      comments: 28,
      shares: 6,
      avatarAsset: 'assets/images/sofiya.png',
    ),
    Post(
      authorName: 'Chloe Ramos',
      date: 'November 30, 2026',
      text: 'Working on the next enhancement for our mobile app.',
      likes: 58,
      comments: 16,
      shares: 2,
      avatarAsset: 'assets/images/princess.png',
    ),
    Post(
      authorName: 'Ethan Flores',
      date: 'December 1, 2026',
      text: 'Custom colors give the app its own identity.',
      likes: 104,
      comments: 31,
      shares: 5,
      avatarAsset: 'assets/images/sofiya.png',
      avatarNetworkUrl: 'https://picsum.photos/id/64/200/200',
      imageUrl: 'https://picsum.photos/id/1025/600/400',
    ),
    Post(
      authorName: 'Mia Navarro',
      date: 'December 2, 2026',
      text: 'Ready for the final checks before submission.',
      likes: 130,
      comments: 45,
      shares: 9,
      avatarAsset: 'assets/images/princess.png',
    ),
  ];

  void _likePost(int index) {
    // setState rebuilds the card so the new like count becomes visible.
    setState(() => _posts[index].likes += 1);
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.sm.h),
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return PostCard(
          authorName: post.authorName,
          date: post.date,
          text: post.text,
          likes: post.likes,
          comments: post.comments,
          shares: post.shares,
          avatarAsset: post.avatarAsset,
          avatarNetworkUrl: post.avatarNetworkUrl,
          imageAsset: post.imageAsset,
          imageUrl: post.imageUrl,
          onLike: () => _likePost(index),
        );
      },
    );
  }
}
