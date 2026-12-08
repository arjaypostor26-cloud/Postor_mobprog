import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_info.dart' as notif;

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<Map<String, dynamic>> notifications = [
    {
      'name': 'Lance Quinones',
      'post': 'Photo',
      'description': 'Liked your recent photo.',
      'time': '2m',
      'unread': true,
      'avatar': 'assets/images/kobe.png',
    },
    {
      'name': 'Thomaro Jhay Malaca',
      'post': 'Status',
      'description': 'Commented on your post.',
      'time': '15m',
      'unread': true,
      'avatar': 'assets/images/noprofilepic.jpg',
    },
    {
      'name': 'Franz Sandoval',
      'post': 'Photo',
      'description': 'Liked your profile picture.',
      'time': '32m',
      'unread': true,
      'avatar': 'assets/images/noprofilepic.jpg',
    },
    {
      'name': 'Ricci Valdez',
      'post': 'Video',
      'description': 'Shared your video.',
      'time': '1h',
      'unread': true,
      'avatar': 'assets/images/noprofilepic.jpg',
    },
    {
      'name': 'Angela Garcia',
      'post': 'Status',
      'description': 'Reacted to your post.',
      'time': '2h',
      'unread': true,
      'avatar': 'assets/images/noprofilepic.jpg',
    },
    {
      'name': 'Mark Villanueva',
      'post': 'Photo',
      'description': 'Commented: Nice picture!',
      'time': '3h',
      'unread': true,
      'avatar': 'assets/images/noprofilepic.jpg',
    },
    {
      'name': 'Joshua Ramos',
      'post': 'Status',
      'description': 'Liked your status.',
      'time': '5h',
      'unread': false,
      'avatar': 'assets/images/noprofilepic.jpg',
    },
    {
      'name': 'Sophia Cruz',
      'post': 'Photo',
      'description': 'Tagged you in a photo.',
      'time': 'Yesterday',
      'unread': false,
      'avatar': 'assets/images/noprofilepic.jpg',
    },
    {
      'name': 'Daniel Flores',
      'post': 'Video',
      'description': 'Reacted to your video.',
      'time': 'Yesterday',
      'unread': false,
      'avatar': 'assets/images/noprofilepic.jpg',
    },
    {
      'name': 'Andrea Lopez',
      'post': 'Status',
      'description': 'Mentioned you in a comment.',
      'time': 'Yesterday',
      'unread': false,
      'avatar': 'assets/images/noprofilepic.jpg',
    },
    {
      'name': 'Carlo Mendoza',
      'post': 'Photo',
      'description': 'Liked your shared photo.',
      'time': 'Yesterday',
      'unread': false,
      'avatar': 'assets/images/noprofilepic.jpg',
    },
    {
      'name': 'Nicole Torres',
      'post': 'Status',
      'description': 'Commented on your status.',
      'time': 'Yesterday',
      'unread': false,
      'avatar': 'assets/images/noprofilepic.jpg',
    },
    {
      'name': 'Gabriel Bautista',
      'post': 'Photo',
      'description': 'Shared your post.',
      'time': 'Yesterday',
      'unread': false,
      'avatar': 'assets/images/noprofilepic.jpg',
    },
    {
      'name': 'Isabella Flores',
      'post': 'Video',
      'description': 'Liked your video.',
      'time': '2 days ago',
      'unread': false,
      'avatar': 'assets/images/noprofilepic.jpg',
    },
    {
      'name': 'Patrick Garcia',
      'post': 'Status',
      'description': 'Reacted with a heart.',
      'time': '2 days ago',
      'unread': false,
      'avatar': 'assets/images/noprofilepic.jpg',
    },
    {
      'name': 'Camille Reyes',
      'post': 'Photo',
      'description': 'Commented: Awesome!',
      'time': '2 days ago',
      'unread': false,
      'avatar': 'assets/images/noprofilepic.jpg',
    },
    {
      'name': 'Miguel Santos',
      'post': 'Status',
      'description': 'Shared your status.',
      'time': '3 days ago',
      'unread': false,
    },
    {
      'name': 'Hannah Lim',
      'post': 'Photo',
      'description': 'Tagged you in a post.',
      'time': '3 days ago',
      'unread': false,
    },
    {
      'name': 'Adrian Cruz',
      'post': 'Video',
      'description': 'Commented on your video.',
      'time': '4 days ago',
      'unread': false,
    },
    {
      'name': 'Bea Martinez',
      'post': 'Status',
      'description': 'Liked your recent update.',
      'time': '5 days ago',
      'unread': false,
    },
  ];

  void markAllAsRead() {
    setState(() {
      for (final notification in notifications) {
        notification['unread'] = false;
      }
    });
  }

  void markAsRead(int index) {
    setState(() {
      notifications[index]['unread'] = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final unreadCount = notifications
        .where((item) => item['unread'] == true)
        .length;

    return Container(
      color: Colors.white,
      child: ListView.builder(
        padding: EdgeInsets.only(bottom: 20.h),
        itemCount: notifications.length + 2,
        itemBuilder: (context, index) {
          // New section heading.
          if (index == 0) {
            return Padding(
              padding: EdgeInsets.fromLTRB(16.w, 18.h, 16.w, 10.h),
              child: Row(
                children: [
                  Text(
                    'New',
                    style: TextStyle(
                      fontSize: 19.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF24202B),
                    ),
                  ),
                  const Spacer(),
                  if (unreadCount > 0)
                    TextButton(
                      onPressed: markAllAsRead,
                      child: Text(
                        'Mark all as read',
                        style: TextStyle(
                          color: const Color(0xFF7652B5),
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ),
            );
          }

          // Earlier section heading.
          if (index == 7) {
            return Padding(
              padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 10.h),
              child: Text(
                'Earlier',
                style: TextStyle(
                  fontSize: 19.sp,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF24202B),
                ),
              ),
            );
          }

          // Adjust list index because of the two headings.
          final notificationIndex = index < 7 ? index - 1 : index - 2;
          final item = notifications[notificationIndex];

          return notif.Notification(
            name: item['name'],
            post: item['post'],
            description: item['description'],
            time: item['time'],
            isUnread: item['unread'],
            avatarAsset: item['avatar'],
            avatarUrl: item['avatarUrl'],
            onTap: () => markAsRead(notificationIndex),
          );
        },
      ),
    );
  }
}
