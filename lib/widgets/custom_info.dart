import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../screens/detail_screen.dart';
import 'custom_text.dart';
import 'user_avatar.dart';

/// Avatar + three lines of info. Used by Notifications and the About tab.
class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage = '',
    this.date = '',
    this.numOfLikes = 0,
    this.atProfiles = false,
    this.imageUrl = '',
  });

  final String name;
  final String post;
  final String description;
  final String avatarImage;
  final String date;
  final int numOfLikes;
  final bool atProfiles; // true on the About tab, which is not clickable
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    final content = Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          UserAvatar(radius: 22.r, imagePath: avatarImage),
          SizedBox(width: ScreenUtil().setSp(10)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(20),
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: atProfiles ? post : 'Posted: $post',
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                ),
                if (date.isNotEmpty)
                  CustomText(
                    text: date,
                    fontSize: ScreenUtil().setSp(11),
                    color: Colors.grey,
                  ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz),
        ],
      ),
    );

    if (atProfiles) return content;

    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => DetailScreen(
            userName: name,
            postContent: post,
            date: date,
            numOfLikes: numOfLikes,
            imageUrl: imageUrl,
            profileImageUrl: avatarImage,
          ),
        ),
      ),
      child: content,
    );
  }
}
