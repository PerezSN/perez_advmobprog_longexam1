import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/notification.dart' as notif;

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  int _selectedFilter = 0;
  final List<String> _filters = ['All', 'Unread', 'Mentions'];

  final List<Map<String, dynamic>> _notifications = [
    {
      'name': 'Angelika Medalla',
      'action': 'reacted to your post',
      'time': '5m ago',
      'avatar': 'assets/images/image1.png',
      'icon': Icons.thumb_up_rounded,
      'iconColor': Color(0xFF2563EB),
      'isUnread': true,
    },
    {
      'name': 'Sean Perez',
      'action': 'commented on your photo: "Looks great!"',
      'time': '1h ago',
      'avatar': 'assets/images/Profile1.png',
      'icon': Icons.chat_bubble_rounded,
      'iconColor': Color(0xFF10B981),
      'isUnread': true,
    },
    {
      'name': 'Maria Santos',
      'action': 'shared a new post in Mobile Dev Group',
      'time': '3h ago',
      'avatar': 'assets/images/avatar_profile.jpg',
      'icon': Icons.share_rounded,
      'iconColor': Color(0xFF8B5CF6),
      'isUnread': false,
    },
    {
      'name': 'Juan dela Cruz',
      'action': 'sent you a friend request',
      'time': '1d ago',
      'avatar': 'assets/images/owl.jpg',
      'icon': Icons.person_add_rounded,
      'iconColor': Color(0xFFF59E0B),
      'isUnread': false,
    },
    {
      'name': 'Mark Villanueva',
      'action': 'mentioned you in a comment',
      'time': '2d ago',
      'avatar': 'assets/images/sample1.jpg',
      'icon': Icons.alternate_email_rounded,
      'iconColor': Color(0xFFEC4899),
      'isUnread': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF0F141C) : const Color(0xFFF6F8FC);
    final cardColor = isDark ? const Color(0xFF18202E) : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF131927);
    final subColor = isDark ? const Color(0xFF8E9BB0) : const Color(0xFF6B7A90);
    final borderColor = isDark ? const Color(0xFF243044) : const Color(0xFFEBF0F7);
    const primaryColor = Color(0xFF2563EB);

    final filteredList = _selectedFilter == 1
        ? _notifications.where((n) => n['isUnread'] == true).toList()
        : _notifications;

    return Container(
      color: bgColor,
      child: ListView(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        children: [
         
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Row(
              children: List.generate(_filters.length, (index) {
                final isSelected = _selectedFilter == index;
                return Padding(
                  padding: EdgeInsets.only(right: 8.w),
                  child: ChoiceChip(
                    label: Text(
                      _filters[index],
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.5.sp,
                        fontWeight: FontWeight.w600,
                        color: isSelected
                            ? Colors.white
                            : (isDark ? Colors.white70 : const Color(0xFF475569)),
                      ),
                    ),
                    selected: isSelected,
                    selectedColor: primaryColor,
                    backgroundColor: isDark
                        ? const Color(0xFF1E283A)
                        : const Color(0xFFEDF2F9),
                    side: BorderSide(
                      color: isSelected ? primaryColor : borderColor,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    onSelected: (selected) {
                      if (selected) setState(() => _selectedFilter = index);
                    },
                  ),
                );
              }),
            ),
          ),
          SizedBox(height: 10.h),

          
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Earlier',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w700,
                    color: textColor,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      for (var n in _notifications) {
                        n['isUnread'] = false;
                      }
                    });
                  },
                  child: Text(
                    'Mark all as read',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      color: primaryColor,
                    ),
                  ),
                ),
              ],
            ),
          ),

          
          ...filteredList.map((item) {
            return notif.Notification(
              name: item['name'] as String,
              post: item['action'] as String,
              description: item['time'] as String,
              avatarPath: item['avatar'] as String?,
              badgeIcon: item['icon'] as IconData?,
              badgeColor: item['iconColor'] as Color?,
              isUnread: item['isUnread'] as bool? ?? false,
            );
          }),
        ],
      ),
    );
  }
}