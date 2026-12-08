import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool isFollowing = false;

  final List<String> photos = [
    'assets/images/cover.jpg',
    'assets/images/myprofile.jpeg.png',
    'assets/images/profilepost.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          // COVER PHOTO AND PROFILE PICTURE
          SizedBox(
            height: 175.h,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 135.h,
                  child: Image.asset(
                    'assets/images/cover.jpg',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: AppColors.lightGrey,
                        alignment: Alignment.center,
                        child: const Text('Cover Photo'),
                      );
                    },
                  ),
                ),

                Positioned(
                  left: 16.w,
                  bottom: 0,
                  child: Container(
                    padding: EdgeInsets.all(4.r),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: CircleAvatar(
                      radius: 43.r,
                      backgroundColor: AppColors.lightGrey,
                      backgroundImage: const AssetImage(
                        'assets/images/myprofile.jpeg.png',
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // PROFILE INFORMATION
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, 8.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Arjay Postor',
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.black,
                  ),
                ),

                SizedBox(height: 5.h),

                Row(
                  children: [
                    Text(
                      '${isFollowing ? 501 : 500} Followers',
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black,
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Text(
                      '350 Following',
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 12.h),

                // FOLLOW AND MESSAGE BUTTONS
                Row(
                  children: [
                    Expanded(
                      child: CustomButton(
                        text: isFollowing ? 'Following' : 'Follow',
                        icon: isFollowing
                            ? Icons.check
                            : Icons.person_add_alt_1,
                        onPressed: () {
                          setState(() {
                            isFollowing = !isFollowing;
                          });
                        },
                      ),
                    ),

                    SizedBox(width: 10.w),

                    Expanded(
                      child: CustomButton(
                        text: 'Message',
                        icon: Icons.message_outlined,
                        isOutlined: true,
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Message button tapped!'),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const Divider(height: 1),

          // PROFILE TABS
          TabBar(
            labelColor: AppColors.facebookBlue,
            unselectedLabelColor: AppColors.grey,
            indicatorColor: AppColors.facebookBlue,
            indicatorWeight: 3,
            labelStyle: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.bold),
            tabs: const [
              Tab(text: 'Posts'),
              Tab(text: 'About'),
              Tab(text: 'Photos'),
            ],
          ),

          // TAB CONTENT
          Expanded(
            child: TabBarView(
              children: [_buildPostsTab(), _buildAboutTab(), _buildPhotosTab()],
            ),
          ),
        ],
      ),
    );
  }

  // POSTS TAB
  Widget _buildPostsTab() {
    return ListView(
      padding: EdgeInsets.only(bottom: 12.h),
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 4.h),
          child: Text(
            'Posts',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.black,
            ),
          ),
        ),

        NewsFeedCard(
          authorName: 'Arjay Postor',
          date: 'December 8, 2026',
          text: 'Welcome to my Profile YOOHOOO! 💜',
          likes: 150,
          imageAsset: 'assets/images/profilepost.jpg',
          onLike: () {},
        ),

        NewsFeedCard(
          authorName: 'Arjay Postor',
          date: 'December 7, 2026',
          text: 'Welcome to my BarkadaUp profile! 💜',
          likes: 85,
          onLike: () {},
        ),
      ],
    );
  }

  // ABOUT TAB
  Widget _buildAboutTab() {
    return ListView(
      padding: EdgeInsets.all(16.w),
      children: [
        Text(
          'About',
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
            color: AppColors.black,
          ),
        ),

        SizedBox(height: 16.h),

        _aboutItem(Icons.school, 'Studied at', 'National University'),

        _aboutItem(Icons.location_on, 'Lives in', 'Manila City'),

        _aboutItem(
          Icons.person,
          'About me',
          'BSIT student who loves technology, basketball, and spending time with friends.',
        ),

        _aboutItem(
          Icons.favorite,
          'Interests',
          'Basketball, Music, Gaming, and Technology',
        ),

        _aboutItem(Icons.calendar_month, 'Joined', 'December 2026'),
      ],
    );
  }

  // REUSABLE ABOUT INFORMATION
  Widget _aboutItem(IconData icon, String title, String description) {
    return Padding(
      padding: EdgeInsets.only(bottom: 20.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.grey, size: 24.r),

          SizedBox(width: 14.w),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(fontSize: 13.sp, color: AppColors.grey),
                ),

                SizedBox(height: 3.h),

                Text(
                  description,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // PHOTOS TAB USING GRIDVIEW
  Widget _buildPhotosTab() {
    return GridView.builder(
      padding: EdgeInsets.all(4.w),
      itemCount: photos.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 4,
        mainAxisSpacing: 4,
      ),
      itemBuilder: (context, index) {
        return Image.asset(
          photos[index],
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: AppColors.lightGrey,
              child: const Icon(
                Icons.image_not_supported,
                color: AppColors.grey,
              ),
            );
          },
        );
      },
    );
  }
}
