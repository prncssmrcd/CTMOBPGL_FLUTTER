import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_info.dart';

// The notifications screen stores notification data in a list and builds
// one reusable CustomInformation widget for every item.

class AppNotification {
  const AppNotification({
    required this.name,
    required this.post,
    required this.description,
    this.avatarAsset,
    this.avatarNetworkUrl,
  });

  final String name;
  final String post;
  final String description;
  final String? avatarAsset;
  final String? avatarNetworkUrl;
}

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  // TODO (Part B): Keep notifications in data instead of writing each card
  // manually. ListView.builder below creates the widgets dynamically.
  static const List<AppNotification> _notifications = [
    AppNotification(
      name: 'Sofiya Reyes',
      post: 'Post',
      description: 'Sofiya posted a new update about Flutter.',
      avatarAsset: 'assets/images/sofiya.png',
    ),
    AppNotification(
      name: 'Miguel Santos',
      post: 'Post',
      description: 'Miguel shared a new study reminder.',
      avatarNetworkUrl: 'https://picsum.photos/id/64/200/200',
    ),
    AppNotification(
      name: 'Andrea Cruz',
      post: 'Post',
      description: 'Andrea posted a photo from class.',
    ),
    AppNotification(
      name: 'Liam Garcia',
      post: 'Post',
      description: 'Liam shared a programming tip.',
    ),
    AppNotification(
      name: 'Bea Villanueva',
      post: 'Post',
      description: 'Bea posted a new activity update.',
    ),
    AppNotification(
      name: 'Noah Mendoza',
      post: 'Post',
      description: 'Noah shared a project milestone.',
    ),
    AppNotification(
      name: 'Chloe Ramos',
      post: 'Post',
      description: 'Chloe posted a new design idea.',
    ),
    AppNotification(
      name: 'Ethan Flores',
      post: 'Post',
      description: 'Ethan shared a useful reference link.',
    ),
    AppNotification(
      name: 'Mia Navarro',
      post: 'Post',
      description: 'Mia posted an announcement for the class.',
    ),
    AppNotification(
      name: 'Lucas Aquino',
      post: 'Post',
      description: 'Lucas shared his progress on the app.',
    ),
    AppNotification(
      name: 'Hannah Bautista',
      post: 'Post',
      description: 'Hannah posted a new learning goal.',
    ),
    AppNotification(
      name: 'Daniel Lim',
      post: 'Post',
      description: 'Daniel shared a helpful coding example.',
    ),
    AppNotification(
      name: 'Isabella Torres',
      post: 'Post',
      description: 'Isabella posted an update from the lab.',
    ),
    AppNotification(
      name: 'Caleb Rivera',
      post: 'Post',
      description: 'Caleb shared a reminder about the deadline.',
    ),
    AppNotification(
      name: 'Ava Castillo',
      post: 'Post',
      description: 'Ava posted a new photo.',
    ),
    AppNotification(
      name: 'Gabriel Diaz',
      post: 'Post',
      description: 'Gabriel shared an idea for the next activity.',
    ),
    AppNotification(
      name: 'Nina Herrera',
      post: 'Post',
      description: 'Nina posted a short message for classmates.',
    ),
    AppNotification(
      name: 'James Tan',
      post: 'Post',
      description: 'James shared a new Flutter resource.',
    ),
    AppNotification(
      name: 'Ella Dominguez',
      post: 'Post',
      description: 'Ella posted her completed screen design.',
    ),
    AppNotification(
      name: 'Marco Reyes',
      post: 'Post',
      description: 'Marco shared a final reminder for the activity.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.all(AppSpacing.lg.w),
      itemCount: _notifications.length,
      itemBuilder: (context, index) {
        final notification = _notifications[index];
        return CustomInformation(
          name: notification.name,
          post: notification.post,
          description: notification.description,
          imageAsset: notification.avatarAsset,
          imageUrl: notification.avatarNetworkUrl,
          icon: const Icon(Icons.notifications_none, color: AppColors.primary),
        );
      },
      separatorBuilder: (context, index) => SizedBox(height: AppSpacing.sm.h),
    );
  }
}
