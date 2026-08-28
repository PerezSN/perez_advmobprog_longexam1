import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import '../services/user_service.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final isDark = themeProvider.isDark;
    final bgColor = isDark ? const Color(0xFF0F141C) : const Color(0xFFF6F8FC);
    final cardColor = isDark ? const Color(0xFF18202E) : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF131927);
    final subColor = isDark ? const Color(0xFF8E9BB0) : const Color(0xFF6B7A90);
    final borderColor = isDark ? const Color(0xFF243044) : const Color(0xFFEBF0F7);
    const primaryColor = Color(0xFF2563EB);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: cardColor,
        elevation: 0,
        scrolledUnderElevation: 1,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.black.withAlpha(25),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: primaryColor,
            size: 20.sp,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Settings',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
            color: textColor,
          ),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
        children: [
       
          _settingsCard(
            isDark: isDark,
            cardColor: cardColor,
            borderColor: borderColor,
            children: [
              _switchTile(
                icon: isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
                iconColor: isDark ? const Color(0xFF818CF8) : const Color(0xFFF59E0B),
                label: 'Dark Mode',
                sub: isDark ? 'Currently Dark Theme' : 'Currently Light Theme',
                value: isDark,
                textColor: textColor,
                subColor: subColor,
                onChanged: (_) => themeProvider.toggleTheme(),
              ),
            ],
          ),
          SizedBox(height: 28.h),

        
          _signOutButton(context, isDark),
        ],
      ),
    );
  }

  Widget _settingsCard({
    required bool isDark,
    required Color cardColor,
    required Color borderColor,
    required List<Widget> children,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: borderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(isDark ? 30 : 6),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _switchTile({
    required IconData icon,
    required Color iconColor,
    required String label,
    required String sub,
    required bool value,
    required Color textColor,
    required Color subColor,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Row(
        children: [
          Container(
            width: 38.w,
            height: 38.w,
            decoration: BoxDecoration(
              color: iconColor.withAlpha(30),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(icon, color: iconColor, size: 20.sp),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: textColor,
                  ),
                ),
                Text(
                  sub,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11.5.sp,
                    color: subColor,
                  ),
                ),
              ],
            ),
          ),
          Switch.adaptive(
            value: value,
            onChanged: onChanged,
            activeThumbColor: const Color(0xFF2563EB),
            activeTrackColor: const Color(0xFF2563EB).withAlpha(120),
          ),
        ],
      ),
    );
  }

  Widget _signOutButton(BuildContext context, bool isDark) {
    return SizedBox(
      width: double.infinity,
      height: 50.h,
      child: OutlinedButton.icon(
        onPressed: () async {
          final confirm = await showDialog<bool>(
            context: context,
            builder: (_) => AlertDialog(
              backgroundColor: isDark ? const Color(0xFF18202E) : Colors.white,
              title: const Text(
                'Sign Out',
                style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold),
              ),
              content: const Text(
                'Are you sure you want to sign out?',
                style: TextStyle(fontFamily: 'Poppins'),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: const Text('Cancel'),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: const Text(
                    'Sign Out',
                    style: TextStyle(color: Color(0xFFEF4444), fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          );
          if (confirm == true && context.mounted) {
            await UserService().logout();
            if (context.mounted) {
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/signin',
                (_) => false,
              );
            }
          }
        },
        icon: Icon(Icons.logout_rounded, size: 19.sp, color: const Color(0xFFEF4444)),
        label: Text(
          'Sign Out',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 14.5.sp,
            fontWeight: FontWeight.w700,
            color: const Color(0xFFEF4444),
          ),
        ),
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Color(0xFFEF4444), width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14.r),
          ),
        ),
      ),
    );
  }
}
