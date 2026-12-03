import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/notification.dart' as notif;

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // List of 20 notifications
  final List<Map<String, String>> notifications = [
    {
      'name': 'Lance Quinones',
      'post': 'Photo',
      'description': 'Liked your recent photo.',
    },
    {
      'name': 'Thomaro Jhay Malaca',
      'post': 'Status',
      'description': 'Commented on your post.',
    },
    {
      'name': 'Franz Sandoval',
      'post': 'Photo',
      'description': 'Liked your profile picture.',
    },
    {
      'name': 'Ricci Valdez',
      'post': 'Video',
      'description': 'Shared your video.',
    },
    {
      'name': 'Angela Garcia',
      'post': 'Status',
      'description': 'Reacted to your post.',
    },
    {
      'name': 'Mark Villanueva',
      'post': 'Photo',
      'description': 'Commented: Nice picture!',
    },
    {
      'name': 'Joshua Ramos',
      'post': 'Status',
      'description': 'Liked your status.',
    },
    {
      'name': 'Sophia Cruz',
      'post': 'Photo',
      'description': 'Tagged you in a photo.',
    },
    {
      'name': 'Daniel Flores',
      'post': 'Video',
      'description': 'Reacted to your video.',
    },
    {
      'name': 'Andrea Lopez',
      'post': 'Status',
      'description': 'Mentioned you in a comment.',
    },
    {
      'name': 'Carlo Mendoza',
      'post': 'Photo',
      'description': 'Liked your shared photo.',
    },
    {
      'name': 'Nicole Torres',
      'post': 'Status',
      'description': 'Commented on your status.',
    },
    {
      'name': 'Gabriel Bautista',
      'post': 'Photo',
      'description': 'Shared your post.',
    },
    {
      'name': 'Isabella Flores',
      'post': 'Video',
      'description': 'Liked your video.',
    },
    {
      'name': 'Patrick Garcia',
      'post': 'Status',
      'description': 'Reacted with a heart.',
    },
    {
      'name': 'Camille Reyes',
      'post': 'Photo',
      'description': 'Commented: Awesome!',
    },
    {
      'name': 'Miguel Santos',
      'post': 'Status',
      'description': 'Shared your status.',
    },
    {
      'name': 'Hannah Lim',
      'post': 'Photo',
      'description': 'Tagged you in a post.',
    },
    {
      'name': 'Adrian Cruz',
      'post': 'Video',
      'description': 'Commented on your video.',
    },
    {
      'name': 'Bea Martinez',
      'post': 'Status',
      'description': 'Liked your recent update.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final notification = notifications[index];

          return notif.Notification(
            name: notification['name']!,
            post: notification['post']!,
            description: notification['description']!,
          );
        },
      ),
    );
  }
}
