import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../screens/detail_screen.dart';
import 'action_button.dart';
import 'comment_box.dart';
import 'comment_button.dart';
import 'custom_text.dart';
import 'like_button.dart';
import 'post_image.dart';
import 'user_avatar.dart';

class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int? numOfLikes;
  final String avatarImage;
  final String? imagePath; // null = text only, '' = fallback box
  final bool hasPlaceholder;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes,
    this.avatarImage = '',
    this.imagePath,
    this.hasPlaceholder = false,
  });

  @override
  Widget build(BuildContext context) {
    final screenUtilSp = ScreenUtil().setSp(10);
    final screenUtilFontUserNameSize = ScreenUtil().setSp(15);
    final screenUtilIconSize = ScreenUtil().setSp(15);

    return Card(
      margin: EdgeInsets.all(screenUtilSp),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        // Enhancement 1: tapping the card opens the post.
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetailScreen(
              userName: userName,
              postContent: postContent,
              date: date,
              numOfLikes: numOfLikes ?? 0,
              imageUrl: imagePath ?? '',
              profileImageUrl: avatarImage,
            ),
          ),
        ),
        child: Padding(
        padding: EdgeInsets.all(screenUtilSp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: avatar, name, date, privacy icon, menu
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                UserAvatar(radius: 20.r, imagePath: avatarImage),
                SizedBox(width: 10.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: userName,
                      fontSize: screenUtilFontUserNameSize,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CustomText(
                          text: date,
                          fontSize: 12.sp,
                          color: Colors.grey,
                        ),
                        SizedBox(width: 3.w),
                        Icon(
                          Icons.public,
                          color: Colors.grey,
                          size: screenUtilIconSize,
                        ),
                      ],
                    ),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.more_horiz),
              ],
            ),
            SizedBox(height: 5.h),
            // post content
            CustomText(
              text: postContent,
              fontSize: 12.sp,
              color: Colors.black,
            ),
            SizedBox(height: 5.h),

            if (imagePath != null) PostImage(imagePath: imagePath!),

            if (hasPlaceholder)
              SizedBox(
                height: 250.h,
                width: double.infinity,
                child: const Placeholder(color: Colors.grey),
              ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                LikeButton(initialLikes: numOfLikes ?? 0),
                const CommentButton(),
                ActionButton(
                  icon: Icons.redo,
                  label: 'Share',
                  onPressed: () {},
                ),
              ],
            ),
            const CommentBox(),
            SizedBox(height: 10.h),
            CustomText(
              text: 'View all comments',
              fontSize: 12.sp,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ],
        ),
      ),
      ),
    );
  }
}
