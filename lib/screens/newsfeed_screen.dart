import 'package:material_ui/material_ui.dart';

import '../widgets/post_card.dart';

/// Data for one post (Enhancement 1): number of likes, date, and the
/// avatar and image (asset path, network URL, or empty).
class _PostData {
  const _PostData({
    required this.userName,
    required this.content,
    required this.date,
    required this.likes,
    this.hasPlaceholder = false,
    this.avatar = '',
    this.image,
  });

  final String userName;
  final String content;
  final String date;
  final int likes;
  final bool hasPlaceholder;
  final String avatar;
  final String? image;
}

const List<_PostData> _posts = [
  _PostData(
    userName: 'Vico Sotto',
    content: 'kita ko si Green Lantern kanina nagkiss kame! #HappyPasigDay #VicoLantern #BerdengIlaw',
    date: '10 hours ago',
    likes: 26407,
    avatar: 'https://api.dicebear.com/9.x/avataaars/png?seed=Vico',
  ),
  _PostData(
    userName: 'Berdeng Ilaw',
    content: 'ako talaga si Green Lantern ahihihihi #BerdengIlaw #Legit #fyp',
    date: '2 min ago',
    likes: 69,
    avatar: 'assets/images/BerdengIlaw.jpeg',
    image: 'assets/images/BerdengIlaw.jpeg',
  ),
  _PostData(
    userName: 'Raffy Wells',
    content: 'Mission accomplished. Kape tol. #TeamWork',
    date: 'November 28',
    likes: 245,
    hasPlaceholder: true,
  ),
  _PostData(
    userName: 'Hulklampo123',
    content: 'Asa snow nako bai. #Snowy',
    date: 'November 27',
    likes: 87,
    image: 'https://picsum.photos/seed/lab_day/600/400',
  ),
  _PostData(
    userName: 'Thaurr',
    content: 'Tropa ko pla guys si Kratos. #GodOfWar',
    date: 'November 25',
    likes: 512,
    image: 'assets/images/thorxkratos.jpg',
  ),
  _PostData(
    userName: 'IbongAdarna',
    content: 'bagong main erp. #Hawkeye',
    date: 'November 22',
    likes: 64,
    image: 'assets/images/marvals_hawkeye.png',
  ),
  _PostData(
    userName: 'WandaGanda',
    content: 'maganda kaya red? #ScarletWitch',
    date: 'November 20',
    likes: 398,
    hasPlaceholder: true,
  ),
  _PostData(
    userName: 'Gagamboy',
    content: 'sino yang Peter Parker n yan papawis lng. #gagambits',
    date: 'November 18',
    likes: 1200,
  ),
  _PostData(
    userName: 'Kapitantanan',
    content: 'bagong buhay bagong kulay. #CaptainAmerica',
    date: 'November 15',
    likes: 156,
    hasPlaceholder: true,
  ),
  _PostData(
    userName: 'Marvel',
    content: 'lopit tol!',
    date: 'November 12',
    likes: 740,
  ),
];

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ListView.builder creates cards only as they scroll into view.
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return PostCard(
          userName: post.userName,
          postContent: post.content,
          date: post.date,
          numOfLikes: post.likes,
          hasPlaceholder: post.hasPlaceholder,
          avatarImage: post.avatar,
          imagePath: post.image,
        );
      },
    );
  }
}
