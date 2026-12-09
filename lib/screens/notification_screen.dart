import 'package:material_ui/material_ui.dart';

import '../widgets/custom_info.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  static const int _notificationCount = 20;

  static const List<String> _names = [
    'Alexander Tolentino',
    'Renshar Leonen',
    'Kurt Balmeo',
    'Jude Belleza',
    'Francis Dela Cruz',
  ];

  static const List<String> _descriptions = [
    'liked your post',
    'commented on your post',
    'shared your post',
    'mentioned you in a comment',
  ];

  // Network image, asset image, and empty (shows the fallback icon).
  static const List<String> _avatars = [
    'https://api.dicebear.com/9.x/avataaars/png?seed=Alexander',
    'assets/images/BerdengIlaw.jpeg',
    '',
  ];

  @override
  Widget build(BuildContext context) {
    // ListView.separated builds only the rows that are on screen, so 20
    // notifications (or 2000) scroll smoothly.
    return Material(
      color: Colors.white,
      child: ListView.separated(
        itemCount: _notificationCount,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          return CustomInfo(
            name: _names[index % _names.length],
            post: 'Post #${index + 1}',
            description: _descriptions[index % _descriptions.length],
            avatarImage: _avatars[index % _avatars.length],
            date: 'December ${index % 8 + 1}',
            numOfLikes: (index + 1) * 12,
            imageUrl: index.isEven
                ? 'https://picsum.photos/seed/notif$index/600/400'
                : '',
          );
        },
      ),
    );
  }
}
