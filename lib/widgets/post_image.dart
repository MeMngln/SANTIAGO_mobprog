import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';

/// Post image from an asset path or a network URL, with a fallback box.
class PostImage extends StatelessWidget {
  const PostImage({super.key, required this.imagePath, this.height});

  final String imagePath;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final path = imagePath.trim();

    Widget image;
    if (path.isEmpty) {
      image = _fallback('No image');
    } else if (path.startsWith('http')) {
      image = Image.network(
        path,
        width: double.infinity,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => _fallback('Image could not load'),
      );
    } else {
      image = Image.asset(
        path,
        width: double.infinity,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => _fallback('Image not found'),
      );
    }

    return ClipRRect(borderRadius: BorderRadius.circular(8.r), child: image);
  }

  Widget _fallback(String message) {
    return Container(
      height: height ?? 200.h,
      width: double.infinity,
      color: Colors.grey[300],
      alignment: Alignment.center,
      child: CustomText(text: message, fontSize: 12.sp, color: Colors.grey),
    );
  }
}
