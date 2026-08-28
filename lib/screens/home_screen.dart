import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/constants.dart';
import '../screens/newsfeed_screen.dart';
import '../screens/notification_screen.dart';
import '../screens/profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();

  final List<String> _titles = ['Home', 'Notifications', 'Profile'];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onTabTap(int value) {
    setState(() => _selectedIndex = value);
    _pageController.animateToPage(
      value,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeProvider>().isDark;
    final bgColor = isDark ? const Color(0xFF0F141C) : const Color(0xFFF6F8FC);
    final barBg = isDark ? const Color(0xFF18202E) : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF131927);
    final subColor = isDark ? const Color(0xFF8E9BB0) : const Color(0xFF6B7A90);
    const primaryColor = Color(0xFF2563EB); // Modern vibrant indigo-blue

    return Scaffold(
      backgroundColor: bgColor,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(56.h),
        child: AppBar(
          backgroundColor: barBg,
          elevation: 0,
          scrolledUnderElevation: 1,
          surfaceTintColor: Colors.transparent,
          shadowColor: Colors.black.withAlpha(25),
          titleSpacing: 16.w,
          title: Text(
            _titles[_selectedIndex],
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 20.sp,
              fontWeight: FontWeight.w700,
              color: textColor,
              letterSpacing: -0.3,
            ),
          ),
          actions: [
            _actionIconButton(
              icon: Icons.settings_rounded,
              isDark: isDark,
              onTap: () => Navigator.pushNamed(context, '/settings'),
            ),
            SizedBox(width: 16.w),
          ],
        ),
      ),
      body: PageView(
        controller: _pageController,
        onPageChanged: (page) => setState(() => _selectedIndex = page),
        children: const [
          NewsFeedScreen(),
          NotificationScreen(),
          ProfileScreen(),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: barBg,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(isDark ? 50 : 15),
              blurRadius: 16,
              offset: const Offset(0, -4),
            ),
          ],
          border: Border(
            top: BorderSide(
              color: isDark ? const Color(0xFF243044) : const Color(0xFFE9EEF5),
              width: 1,
            ),
          ),
        ),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
        child: SafeArea(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navButton(
                index: 0,
                icon: Icons.home_rounded,
                label: 'Home',
                isDark: isDark,
                primaryColor: primaryColor,
                subColor: subColor,
              ),
              _navButton(
                index: 1,
                icon: Icons.notifications_rounded,
                label: 'Notifications',
                badgeCount: 3,
                isDark: isDark,
                primaryColor: primaryColor,
                subColor: subColor,
              ),
              _navButton(
                index: 2,
                icon: Icons.person_rounded,
                label: 'Profile',
                isDark: isDark,
                primaryColor: primaryColor,
                subColor: subColor,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _actionIconButton({
    required IconData icon,
    required bool isDark,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 38.w,
        height: 38.w,
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF243044) : const Color(0xFFEDF2F9),
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: 19.sp,
          color: isDark ? Colors.white70 : const Color(0xFF475569),
        ),
      ),
    );
  }

  Widget _navButton({
    required int index,
    required IconData icon,
    required String label,
    int badgeCount = 0,
    required bool isDark,
    required Color primaryColor,
    required Color subColor,
  }) {
    final isSelected = _selectedIndex == index;

    return InkWell(
      onTap: () => _onTabTap(index),
      borderRadius: BorderRadius.circular(14.r),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: isSelected
              ? primaryColor.withAlpha(isDark ? 40 : 25)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(14.r),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(
                  icon,
                  size: 22.sp,
                  color: isSelected ? primaryColor : subColor,
                ),
                if (badgeCount > 0 && !isSelected)
                  Positioned(
                    top: -3.h,
                    right: -5.w,
                    child: Container(
                      padding: EdgeInsets.all(3.w),
                      decoration: const BoxDecoration(
                        color: Color(0xFFEF4444),
                        shape: BoxShape.circle,
                      ),
                      constraints: BoxConstraints(minWidth: 14.w, minHeight: 14.w),
                      child: Center(
                        child: Text(
                          '$badgeCount',
                          style: TextStyle(
                            fontSize: 9.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            if (isSelected) ...[
              SizedBox(width: 8.w),
              Text(
                label,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w700,
                  color: primaryColor,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}