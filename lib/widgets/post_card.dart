import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';

class NewsFeedCard extends StatelessWidget {
  static const Map<String, String> _avatarAssetsByAuthor = {
    'Arjay Postor': 'assets/images/myprofile.jpeg.png',
    'Lance Quinones': 'assets/images/kobe.png',
  };

  const NewsFeedCard({
    super.key,
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    this.imageAsset,
    this.imageUrl,
    required this.onLike,
  });

  final String authorName;
  final String date;
  final String text;
  final int likes;
  final String? imageAsset;
  final String? imageUrl;
  final VoidCallback onLike;

  @override
  Widget build(BuildContext context) {
    final profileImageAsset = _avatarAssetsByAuthor[authorName];

    return Card(
      margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      color: AppColors.white,
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // AUTHOR INFORMATION
            Row(
              children: [
                CircleAvatar(
                  radius: 20.r,
                  backgroundColor: AppColors.lightGrey,
                  backgroundImage: profileImageAsset == null
                      ? null
                      : AssetImage(profileImageAsset),
                  child: profileImageAsset == null
                      ? const Icon(Icons.person, color: AppColors.grey)
                      : null,
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(text: authorName, fontWeight: FontWeight.bold),
                      CustomText(
                        text: date,
                        fontSize: 13,
                        color: AppColors.grey,
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz, color: AppColors.grey),
              ],
            ),

            SizedBox(height: 10.h),

            // POST TEXT
            CustomText(text: text),

            SizedBox(height: 10.h),

            // IMAGE SUPPORT: ASSET, NETWORK, AND FALLBACK
            if ((imageUrl != null && imageUrl!.trim().isNotEmpty) ||
                (imageAsset != null && imageAsset!.trim().isNotEmpty))
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: imageUrl != null && imageUrl!.trim().isNotEmpty
                    ? Image.network(
                        imageUrl!,
                        width: double.infinity,
                        height: 200.h,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return _imageFallback();
                        },
                      )
                    : Image.asset(
                        imageAsset!,
                        width: double.infinity,
                        height: 200.h,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return _imageFallback();
                        },
                      ),
              ),

            SizedBox(height: 10.h),

            // LIKES AND COMMENTS
            Row(
              children: [
                const Icon(
                  Icons.thumb_up,
                  color: AppColors.facebookBlue,
                  size: 18,
                ),
                SizedBox(width: 4.w),
                CustomText(text: '$likes'),
                const Spacer(),
                Flexible(
                  child: Text(
                    '42 Comments   5 Shares',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 13.sp, color: AppColors.grey),
                  ),
                ),
              ],
            ),

            const Divider(),

            // ACTION BUTTONS
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _ActionButton(
                  icon: Icons.thumb_up_outlined,
                  label: 'Like',
                  onTap: onLike,
                ),
                const _ActionButton(
                  icon: Icons.comment_outlined,
                  label: 'Comment',
                ),
                const _ActionButton(icon: Icons.share_outlined, label: 'Share'),
              ],
            ),

            SizedBox(height: 8.h),

            // COMMENT FIELD
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: AppColors.lightGrey,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: const CustomText(
                text: 'Write a comment...',
                color: AppColors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _imageFallback() {
    return Container(
      width: double.infinity,
      height: 150.h,
      color: AppColors.lightGrey,
      alignment: Alignment.center,
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.image_not_supported, color: AppColors.grey, size: 35),
          SizedBox(height: 6),
          Text('Image unavailable', style: TextStyle(color: AppColors.grey)),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({required this.icon, required this.label, this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 6.h, horizontal: 4.w),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: AppColors.grey, size: 20),
            SizedBox(width: 6.w),
            CustomText(text: label, color: AppColors.grey),
          ],
        ),
      ),
    );
  }
}
