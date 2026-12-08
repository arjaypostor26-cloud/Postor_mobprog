import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Notification extends StatelessWidget {
  const Notification({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.time = '',
    this.isUnread = false,
    this.avatarAsset,
    this.avatarUrl,
    this.onTap,
  });

  final String name;
  final String post;
  final String description;
  final String time;
  final bool isUnread;
  final String? avatarAsset;
  final String? avatarUrl;
  final VoidCallback? onTap;

  // Generate initials when there is no profile picture.
  String get initials {
    final parts = name.trim().split(' ');

    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }

    return name.isNotEmpty ? name[0].toUpperCase() : '?';
  }

  // Different avatar colors.
  Color get avatarColor {
    final colors = [
      const Color(0xFF4267B2),
      const Color(0xFF7652B5),
      const Color(0xFF008577),
      const Color(0xFFE07A5F),
      const Color(0xFF3D85C6),
      const Color(0xFFB56576),
      const Color(0xFF6A994E),
    ];

    return colors[name.hashCode.abs() % colors.length];
  }

  // Display initials as fallback.
  Widget _buildInitials() {
    return Center(
      child: Text(
        initials,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 17.sp,
        ),
      ),
    );
  }

  // Support asset images, network images, and fallback initials.
  Widget _buildAvatar() {
    final hasNetworkImage = avatarUrl != null && avatarUrl!.trim().isNotEmpty;

    final hasAssetImage = avatarAsset != null && avatarAsset!.trim().isNotEmpty;

    if (hasNetworkImage) {
      return CircleAvatar(
        radius: 27.r,
        backgroundColor: avatarColor,
        child: ClipOval(
          child: Image.network(
            avatarUrl!,
            width: 54.r,
            height: 54.r,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return _buildInitials();
            },
          ),
        ),
      );
    }

    if (hasAssetImage) {
      return CircleAvatar(
        radius: 27.r,
        backgroundColor: avatarColor,
        child: ClipOval(
          child: Image.asset(
            avatarAsset!,
            width: 54.r,
            height: 54.r,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return _buildInitials();
            },
          ),
        ),
      );
    }

    return CircleAvatar(
      radius: 27.r,
      backgroundColor: avatarColor,
      child: _buildInitials(),
    );
  }

  // Notification reaction icons.
  IconData get reactionIcon {
    final text = description.toLowerCase();

    if (text.contains('heart')) {
      return Icons.favorite;
    } else if (text.contains('comment')) {
      return Icons.chat_bubble;
    } else if (text.contains('tagged') || text.contains('mention')) {
      return Icons.person;
    } else if (text.contains('shared')) {
      return Icons.share;
    } else if (text.contains('video')) {
      return Icons.play_arrow;
    }

    return Icons.thumb_up;
  }

  Color get reactionColor {
    if (reactionIcon == Icons.favorite) {
      return const Color(0xFFFA3E5F);
    }

    if (reactionIcon == Icons.chat_bubble) {
      return const Color(0xFF7652B5);
    }

    return const Color(0xFF1877F2);
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isUnread ? const Color(0xFFEAF3FF) : Colors.white,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 11.h),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Profile picture and reaction badge.
              Stack(
                clipBehavior: Clip.none,
                children: [
                  _buildAvatar(),

                  Positioned(
                    right: -3.w,
                    bottom: -2.h,
                    child: Container(
                      width: 23.r,
                      height: 23.r,
                      decoration: BoxDecoration(
                        color: reactionColor,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: Icon(
                        reactionIcon,
                        size: 12.r,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(width: 12.w),

              // Notification details.
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: name,
                            style: TextStyle(
                              color: const Color(0xFF202124),
                              fontSize: 14.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            text: ' $description',
                            style: TextStyle(
                              color: const Color(0xFF303030),
                              fontSize: 13.sp,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 4.h),

                    Text(
                      time,
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: isUnread
                            ? const Color(0xFF1877F2)
                            : Colors.grey.shade600,
                        fontWeight: isUnread
                            ? FontWeight.w600
                            : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(width: 8.w),

              // Unread indicator and more options.
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (isUnread)
                    Container(
                      width: 9.r,
                      height: 9.r,
                      decoration: const BoxDecoration(
                        color: Color(0xFF1877F2),
                        shape: BoxShape.circle,
                      ),
                    )
                  else
                    Icon(
                      Icons.more_horiz,
                      size: 21.r,
                      color: Colors.grey.shade600,
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
