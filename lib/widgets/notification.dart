import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/avatar.dart';

class Notification extends StatelessWidget {
  const Notification({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarPath,
    this.badgeIcon,
    this.badgeColor,
    this.isUnread = false,
  });

  final String name;
  final String post;
  final String description;
  final String? avatarPath;
  final IconData? badgeIcon;
  final Color? badgeColor;
  final bool isUnread;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardBg = isUnread
        ? (isDark
            ? const Color(0xFF2563EB).withAlpha(30)
            : const Color(0xFF2563EB).withAlpha(15))
        : (isDark ? const Color(0xFF18202E) : Colors.white);
    final textColor = isDark ? Colors.white : const Color(0xFF131927);
    final subColor = isDark ? const Color(0xFF8E9BB0) : const Color(0xFF6B7A90);
    final borderColor = isDark ? const Color(0xFF243044) : const Color(0xFFEBF0F7);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 14.w, vertical: 4.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: isUnread ? const Color(0xFF2563EB).withAlpha(80) : borderColor,
          width: 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
         
          Stack(
            clipBehavior: Clip.none,
            children: [
              Avatar(
                imagePath: avatarPath ?? 'assets/images/avatar_profile.jpg',
                size: 46,
                showBorder: true,
              ),
              if (badgeIcon != null)
                Positioned(
                  bottom: -2.h,
                  right: -2.w,
                  child: Container(
                    padding: EdgeInsets.all(3.w),
                    decoration: BoxDecoration(
                      color: badgeColor ?? const Color(0xFF2563EB),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isDark ? const Color(0xFF18202E) : Colors.white,
                        width: 2,
                      ),
                    ),
                    child: Icon(badgeIcon, size: 10.sp, color: Colors.white),
                  ),
                ),
            ],
          ),
          SizedBox(width: 12.w),

         
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13.5.sp,
                      color: textColor,
                      height: 1.35,
                    ),
                    children: [
                      TextSpan(
                        text: '$name ',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      TextSpan(
                        text: post,
                        style: TextStyle(
                          color: isDark
                              ? const Color(0xFFCBD5E1)
                              : const Color(0xFF475569),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  description,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11.5.sp,
                    fontWeight: FontWeight.w500,
                    color: subColor,
                  ),
                ),
              ],
            ),
          ),

        
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (isUnread)
                Container(
                  width: 8.w,
                  height: 8.w,
                  margin: EdgeInsets.only(bottom: 8.h),
                  decoration: const BoxDecoration(
                    color: Color(0xFF2563EB),
                    shape: BoxShape.circle,
                  ),
                ),
              Icon(Icons.more_horiz_rounded, size: 18.sp, color: subColor),
            ],
          ),
        ],
      ),
    );
  }
}
