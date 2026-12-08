import 'package:material_ui/material_ui.dart';

/// CircleAvatar that accepts an asset path or a network URL.
/// A person icon shows when the value is empty or the image fails to load.
class UserAvatar extends StatelessWidget {
  const UserAvatar({super.key, this.radius = 18, this.imagePath = ''});

  final double radius;
  final String imagePath;

  @override
  Widget build(BuildContext context) {
    final path = imagePath.trim();
    final ImageProvider? image = path.isEmpty
        ? null
        : path.startsWith('http')
            ? NetworkImage(path)
            : AssetImage(path);

    return CircleAvatar(
      radius: radius,
      backgroundColor: Colors.grey[300],
      foregroundImage: image,
      onForegroundImageError: image == null ? null : (_, _) {},
      child: Icon(Icons.person, size: radius * 1.2, color: Colors.grey[700]),
    );
  }
}
