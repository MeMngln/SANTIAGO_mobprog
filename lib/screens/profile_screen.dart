import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';
import '../widgets/post_image.dart';
import '../widgets/user_avatar.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _header(),
              SizedBox(height: 55.h),
              _details(),
              SizedBox(height: 10.h),
              TabBar(
                indicatorColor: fbDarkPrimary,
                tabs: [
                  for (final title in ['Posts', 'About', 'Photos'])
                    Tab(child: CustomText(text: title, fontSize: 15.sp, color: Colors.black)),
                ],
              ),
              SizedBox(
                height: 2000.h,
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Cover photo with the profile picture overlapping its bottom edge.
  Widget _header() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 200,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            image: const DecorationImage(
              image: NetworkImage(profileCover),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          bottom: -50,
          left: 20.w,
          child: Stack(
            children: [
              UserAvatar(radius: 50.w, imagePath: profileAvatar),
              Positioned(
                bottom: 0,
                right: 0,
                child: CircleAvatar(
                  radius: 15,
                  backgroundColor: Colors.grey[300],
                  child: const Icon(
                    Icons.camera_alt,
                    size: 16,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Name, follower counts and buttons.
  Widget _details() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(text: profileName, fontSize: 15.sp, color: Colors.black, fontWeight: FontWeight.bold),
          SizedBox(height: 10.h),
          Row(
            children: [
              CustomText(text: profileFollowers, fontSize: 15.sp, color: Colors.black, fontWeight: FontWeight.bold),
              SizedBox(width: 5.w),
              CustomText(text: 'followers', fontSize: 15.sp, color: Colors.grey),
              SizedBox(width: 5.w),
              Icon(Icons.circle, size: 5.sp, color: Colors.grey),
              SizedBox(width: 5.w),
              CustomText(text: profileFollowing, fontSize: 15.sp, color: Colors.black, fontWeight: FontWeight.bold),
              SizedBox(width: 5.w),
              CustomText(text: 'following', fontSize: 15.sp, color: Colors.grey),
            ],
          ),
          SizedBox(height: 10.h),
          Row(
            children: [
              CustomButton(
                buttonName: 'Follow',
                buttonType: 'elevated',
                onPressed: () {},
              ),
              SizedBox(width: 10.w),
              CustomButton(buttonName: 'Message', onPressed: () {}),
            ],
          ),
        ],
      ),
    );
  }

  Widget _posts() {
    return const SingleChildScrollView(
      physics: NeverScrollableScrollPhysics(),
      child: Column(
        children: [
          PostCard(
            userName: profileName,
            postContent: 'Homie yan si Vico #VicoLantern',
            date: 'Today at 10:30 AM',
            numOfLikes: 120,
            avatarImage: profileAvatar,
          ),
          PostCard(
            userName: profileName,
            postContent: 'Basta makapagpost lng',
            date: 'Yesterday at 3:45 PM',
            numOfLikes: 85,
            avatarImage: profileAvatar,
            imagePath: 'https://picsum.photos/seed/coding/600/400',
          ),
        ],
      ),
    );
  }

  // Replace the text in [brackets] with your own details.
  Widget _about() {
    return const SingleChildScrollView(
      physics: NeverScrollableScrollPhysics(),
      child: Column(
        children: [
          CustomInfo(
            atProfiles: true,
            name: 'Education',
            post: 'BSIT-MWA',
            description: 'Studies at NATIONAL UNIVERSITY-MANILA',
            avatarImage: profileAvatar,
          ),
          CustomInfo(
            atProfiles: true,
            name: 'Lives in',
            post: 'Pasig City',
            description: 'From Pasig City, Philippines',
            avatarImage: profileAvatar,
          ),
          CustomInfo(
            atProfiles: true,
            name: 'Hobbies',
            post: 'Gaming, and Reading',
            description: 'I enjoy spending time with friends and family while exploring new places.',
            avatarImage: profileAvatar,
          ),
        ],
      ),
    );
  }

  Widget _photos() {
    return GridView.count(
      primary: false,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: const [
        PostImage(imagePath: 'assets/images/BerdengIlaw.jpeg', height: double.infinity),
        PostImage(imagePath: 'https://picsum.photos/seed/photo1/300/300', height: double.infinity),
        PostImage(imagePath: 'https://picsum.photos/seed/photo2/300/300', height: double.infinity),
        PostImage(imagePath: 'https://picsum.photos/seed/photo3/300/300', height: double.infinity),
        PostImage(imagePath: 'https://picsum.photos/seed/photo4/300/300', height: double.infinity),
        PostImage(imagePath: '', height: double.infinity),
      ],
    );
  }
}
