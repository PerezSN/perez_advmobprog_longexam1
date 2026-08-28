import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../models/post.dart';
import '../widgets/avatar.dart';
import '../widgets/likebutton.dart';
import '../widgets/commentbutton.dart';
import '../widgets/comment_sheet.dart';


const _postImages = [
  'assets/images/sample1.jpg',
  'assets/images/image1.png',
  'assets/images/owl.jpg',
  null,
  'assets/images/Profile1.png',
];

const _userNames = [
  'Sean Perez',
  'Angelika Medalla',
  'Maria Santos',
  'Juan dela Cruz',
  'Ana Reyes',
  'Mark Villanueva',
  'Christine Go',
];

const _userAvatars = [
  'assets/images/avatar_profile.jpg',
  'assets/images/Profile1.png',
  'assets/images/image1.png',
  'assets/images/avatar_profile.jpg',
  'assets/images/owl.jpg',
];

class NewsFeedCard extends StatelessWidget {
  final Post post;

  const NewsFeedCard({super.key, required this.post});

  void _openComments(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => CommentSheet(postId: post.id),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDark ? const Color(0xFF18202E) : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF131927);
    final subColor = isDark ? const Color(0xFF8E9BB0) : const Color(0xFF6B7A90);
    final borderColor = isDark ? const Color(0xFF243044) : const Color(0xFFEBF0F7);
    final inputBg = isDark ? const Color(0xFF212B3D) : const Color(0xFFF3F6FB);

    final userName = _userNames[post.userId % _userNames.length];
    final avatarPath = _userAvatars[post.userId % _userAvatars.length];
    final postImagePath = _postImages[post.id % _postImages.length];

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 14.w, vertical: 7.h),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: borderColor, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(isDark ? 30 : 8),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
       
          Padding(
            padding: EdgeInsets.fromLTRB(14.w, 14.h, 14.w, 8.h),
            child: Row(
              children: [
                Avatar(
                  imagePath: avatarPath,
                  size: 44,
                  showBorder: true,
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        userName,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 14.5.sp,
                          fontWeight: FontWeight.w700,
                          color: textColor,
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            '${(post.id % 12) + 1}h ago  • ',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 11.5.sp,
                              color: subColor,
                            ),
                          ),
                          Icon(Icons.public_rounded, size: 12.sp, color: subColor),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.more_horiz_rounded, color: subColor),
                  onPressed: () {},
                ),
              ],
            ),
          ),

     
          if (post.title.isNotEmpty)
            Padding(
              padding: EdgeInsets.fromLTRB(14.w, 2.h, 14.w, 4.h),
              child: Text(
                post.title,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w700,
                  color: textColor,
                ),
              ),
            ),

          
          if (post.body.isNotEmpty)
            Padding(
              padding: EdgeInsets.fromLTRB(14.w, 4.h, 14.w, 10.h),
              child: Text(
                post.body,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 13.5.sp,
                  color: isDark ? const Color(0xFFD3D8E2) : const Color(0xFF334155),
                  height: 1.45,
                ),
              ),
            ),

          
          if (post.tags.isNotEmpty)
            Padding(
              padding: EdgeInsets.fromLTRB(14.w, 0, 14.w, 10.h),
              child: Wrap(
                spacing: 6.w,
                runSpacing: 4.h,
                children: post.tags.map((tag) {
                  return Container(
                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2563EB).withAlpha(isDark ? 35 : 20),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Text(
                      '#$tag',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF2563EB),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

          
          if (postImagePath != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(12.r),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: Image.asset(
                    postImagePath,
                    width: double.infinity,
                    height: 230.h,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

          
          Padding(
            padding: EdgeInsets.fromLTRB(14.w, 12.h, 14.w, 8.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    _badgeIcon(Icons.favorite_rounded, const Color(0xFFEC4899)),
                    SizedBox(width: 3.w),
                    _badgeIcon(Icons.thumb_up_rounded, const Color(0xFF2563EB)),
                    SizedBox(width: 6.w),
                    Text(
                      '${post.likes}',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.5.sp,
                        fontWeight: FontWeight.w600,
                        color: subColor,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      '${(post.id * 3) % 24 + 2} comments',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.sp,
                        color: subColor,
                      ),
                    ),
                    Text(
                      '  •  ${post.views} views',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.sp,
                        color: subColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Divider(height: 1, color: borderColor, indent: 14.w, endIndent: 14.w),

         
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                LikeButton(
                  likes: post.likes,
                  initiallyLiked: false,
                ),
                _actionBtn(
                  icon: Icons.chat_bubble_outline_rounded,
                  label: 'Comment',
                  color: subColor,
                  onTap: () => _openComments(context),
                ),
                _actionBtn(
                  icon: Icons.share_outlined,
                  label: 'Share',
                  color: subColor,
                  onTap: () {},
                ),
              ],
            ),
          ),

          
          Padding(
            padding: EdgeInsets.fromLTRB(14.w, 4.h, 14.w, 12.h),
            child: InkWell(
              onTap: () => _openComments(context),
              borderRadius: BorderRadius.circular(14.r),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: inputBg,
                  borderRadius: BorderRadius.circular(14.r),
                  border: Border.all(color: borderColor),
                ),
                child: Row(
                  children: [
                    Avatar(
                      imagePath: 'assets/images/avatar_profile.jpg',
                      size: 26,
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Text(
                        'Add a comment...',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 12.5.sp,
                          color: subColor,
                        ),
                      ),
                    ),
                    Icon(Icons.send_rounded, size: 16.sp, color: const Color(0xFF2563EB)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _badgeIcon(IconData icon, Color color) {
    return Container(
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 10.sp, color: Colors.white),
    );
  }

  Widget _actionBtn({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10.r),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        child: Row(
          children: [
            Icon(icon, color: color, size: 18.sp),
            SizedBox(width: 6.w),
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
