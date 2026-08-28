import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/constants.dart';
import '../widgets/custom_font.dart';

class Avatar extends StatelessWidget {
  final String? imagePath;
  final String? networkUrl;
  final double size;
  final bool showBorder;

  const Avatar({
    super.key,
    this.imagePath,
    this.networkUrl,
    this.size = 40,
    this.showBorder = false,
  });

  @override
  Widget build(BuildContext context) {
    final border = showBorder
        ? Border.all(color: Colors.white, width: 2.5)
        : null;

    ImageProvider? provider;
    if (networkUrl != null && networkUrl!.isNotEmpty) {
      provider = NetworkImage(networkUrl!);
    } else if (imagePath != null) {
      provider = AssetImage(imagePath!);
    }

    return Container(
      width: size.w,
      height: size.w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: border,
        color: Colors.grey[300],
        image: provider != null
            ? DecorationImage(image: provider, fit: BoxFit.cover)
            : null,
      ),
      child: provider == null
          ? Icon(Icons.person, size: size * 0.55, color: Colors.white)
          : null,
    );
  }
}