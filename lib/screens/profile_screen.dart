import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../models/post.dart';
import '../models/user.dart';
import '../services/post_service.dart';
import '../services/user_service.dart';
import '../widgets/comment_sheet.dart';
import '../widgets/likebutton.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  final UserService _userService = UserService();
  final PostService _postService = PostService();

  late Future<User> _userFuture;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _userFuture = _userService.getUser();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF0F141C) : const Color(0xFFF6F8FC);
    final cardColor = isDark ? const Color(0xFF18202E) : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF131927);
    final subColor = isDark ? const Color(0xFF8E9BB0) : const Color(0xFF6B7A90);
    final borderColor = isDark ? const Color(0xFF243044) : const Color(0xFFEBF0F7);
    const primaryColor = Color(0xFF2563EB);

    return FutureBuilder<User>(
      future: _userFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(
            child: CircularProgressIndicator(color: primaryColor),
          );
        }
        if (snapshot.hasError || !snapshot.hasData) {
          return Center(
            child: Text(
              'Error loading profile.',
              style: TextStyle(fontFamily: 'Poppins', fontSize: 14.sp),
            ),
          );
        }

        final user = snapshot.data!;

        return Container(
          color: bgColor,
          child: NestedScrollView(
            headerSliverBuilder: (context, innerBoxIsScrolled) => [
             
              SliverToBoxAdapter(
                child: _buildProfileHeader(
                  user: user,
                  isDark: isDark,
                  cardColor: cardColor,
                  textColor: textColor,
                  subColor: subColor,
                  borderColor: borderColor,
                  primaryColor: primaryColor,
                  context: context,
                ),
              ),

             
              SliverPersistentHeader(
                pinned: true,
                delegate: _TabBarDelegate(
                  TabBar(
                    controller: _tabController,
                    labelColor: primaryColor,
                    unselectedLabelColor: subColor,
                    indicatorColor: primaryColor,
                    indicatorWeight: 3,
                    labelStyle: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                    ),
                    unselectedLabelStyle: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                    tabs: const [
                      Tab(text: 'Posts'),
                      Tab(text: 'About'),
                      Tab(text: 'Photos'),
                    ],
                  ),
                  isDark: isDark,
                  tabBg: cardColor,
                  borderColor: borderColor,
                ),
              ),
            ],
            body: TabBarView(
              controller: _tabController,
              children: [
                _PostsTab(userId: user.id, isDark: isDark, bgColor: bgColor),
                _AboutTab(
                  user: user,
                  isDark: isDark,
                  cardColor: cardColor,
                  textColor: textColor,
                  subColor: subColor,
                  borderColor: borderColor,
                ),
                _PhotosTab(isDark: isDark),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildProfileHeader({
    required User user,
    required bool isDark,
    required Color cardColor,
    required Color textColor,
    required Color subColor,
    required Color borderColor,
    required Color primaryColor,
    required BuildContext context,
  }) {
    return Container(
      color: cardColor,
      margin: EdgeInsets.only(bottom: 8.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: double.infinity,
                height: 170.h,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1E3A8A), Color(0xFF3B82F6)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Image.asset(
                  'assets/images/sample1.jpg',
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                ),
              ),
             
              Positioned(
                bottom: -44.h,
                left: 20.w,
                child: Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: cardColor, width: 4),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withAlpha(isDark ? 80 : 20),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: CircleAvatar(
                        radius: 46.r,
                        backgroundImage: user.image.isNotEmpty
                            ? NetworkImage(user.image)
                            : const AssetImage('assets/images/avatar_profile.jpg')
                                as ImageProvider,
                      ),
                    ),
                    Positioned(
                      bottom: 2.h,
                      right: 2.w,
                      child: Container(
                        padding: EdgeInsets.all(4.w),
                        decoration: BoxDecoration(
                          color: primaryColor,
                          shape: BoxShape.circle,
                          border: Border.all(color: cardColor, width: 2),
                        ),
                        child: Icon(Icons.camera_alt_rounded, size: 12.sp, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 50.h),

        
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.fullName,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w800,
                    color: textColor,
                    letterSpacing: -0.3,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  '@${user.username}',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 13.5.sp,
                    fontWeight: FontWeight.w500,
                    color: primaryColor,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  'Software Developer • Mobile Enthusiast • Building cool stuff 🚀',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12.5.sp,
                    color: subColor,
                  ),
                ),
                SizedBox(height: 16.h),

                
                Container(
                  padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF212B3D) : const Color(0xFFF3F6FB),
                    borderRadius: BorderRadius.circular(14.r),
                    border: Border.all(color: borderColor),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _statColumn('Posts', '12', textColor, subColor),
                      _statDivider(borderColor),
                      _statColumn('Followers', '1.2K', textColor, subColor),
                      _statDivider(borderColor),
                      _statColumn('Following', '480', textColor, subColor),
                    ],
                  ),
                ),
                SizedBox(height: 14.h),

                SizedBox(height: 12.h),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _statColumn(String label, String count, Color textColor, Color subColor) {
    return Column(
      children: [
        Text(
          count,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 16.sp,
            fontWeight: FontWeight.w800,
            color: textColor,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 11.5.sp,
            color: subColor,
          ),
        ),
      ],
    );
  }

  Widget _statDivider(Color color) {
    return Container(
      width: 1,
      height: 24.h,
      color: color,
    );
  }
}


class _PostsTab extends StatefulWidget {
  final int userId;
  final bool isDark;
  final Color bgColor;

  const _PostsTab({
    required this.userId,
    required this.isDark,
    required this.bgColor,
  });

  @override
  State<_PostsTab> createState() => _PostsTabState();
}

class _PostsTabState extends State<_PostsTab>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  late Future<List<Post>> _postsFuture;
  //get posts of the user by user id
  @override
  void initState() {
    super.initState();
    _postsFuture = PostService().getPostsByUser(widget.userId);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final isDark = widget.isDark;
    final cardColor = isDark ? const Color(0xFF18202E) : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF131927);
    final subColor = isDark ? const Color(0xFF8E9BB0) : const Color(0xFF6B7A90);
    final borderColor = isDark ? const Color(0xFF243044) : const Color(0xFFEBF0F7);

    return FutureBuilder<List<Post>>(
      future: _postsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFF2563EB)),
          );
        }
        if (snapshot.hasError) {
          return Center(
            child: Text(
              'Failed to load posts.',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 13.sp,
                color: subColor,
              ),
            ),
          );
        }
        final posts = snapshot.data ?? [];
        if (posts.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.article_outlined, size: 48.sp, color: subColor),
                SizedBox(height: 10.h),
                Text(
                  'No posts yet.',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 14.sp,
                    color: subColor,
                  ),
                ),
              ],
            ),
          );
        }
        return ListView.builder(
          padding: EdgeInsets.symmetric(vertical: 8.h),
          itemCount: posts.length,
          itemBuilder: (context, i) => _ProfilePostCard(
            post: posts[i],
            isDark: isDark,
            cardColor: cardColor,
            textColor: textColor,
            subColor: subColor,
            borderColor: borderColor,
          ),
        );
      },
    );
  }
}

class _ProfilePostCard extends StatelessWidget {
  final Post post;
  final bool isDark;
  final Color cardColor;
  final Color textColor;
  final Color subColor;
  final Color borderColor;

  static const _images = [
    'assets/images/image1.png',
    'assets/images/owl.jpg',
    null,
    'assets/images/sample1.jpg',
    null,
  ];

  const _ProfilePostCard({
    required this.post,
    required this.isDark,
    required this.cardColor,
    required this.textColor,
    required this.subColor,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    final imgPath = _images[post.id % _images.length];

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20.r,
                backgroundImage: const AssetImage('assets/images/avatar_profile.jpg'),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'You',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                        color: textColor,
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          '${post.id}h ago • ',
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
              Icon(Icons.more_horiz_rounded, color: subColor),
            ],
          ),
          SizedBox(height: 8.h),
          if (post.title.isNotEmpty)
            Padding(
              padding: EdgeInsets.only(bottom: 4.h),
              child: Text(
                post.title,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 14.5.sp,
                  fontWeight: FontWeight.w700,
                  color: textColor,
                ),
              ),
            ),
          Text(
            post.body,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 13.sp,
              color: isDark ? const Color(0xFFD3D8E2) : const Color(0xFF334155),
              height: 1.4,
            ),
          ),
          if (imgPath != null) ...[
            SizedBox(height: 10.h),
            ClipRRect(
              borderRadius: BorderRadius.circular(12.r),
              child: Image.asset(
                imgPath,
                width: double.infinity,
                height: 200.h,
                fit: BoxFit.cover,
              ),
            ),
          ],
          SizedBox(height: 12.h),
          Divider(height: 1, color: borderColor),
          Padding(
            padding: EdgeInsets.only(top: 6.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                LikeButton(likes: post.likes),
                InkWell(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (_) => CommentSheet(postId: post.id),
                    );
                  },
                  child: Row(
                    children: [
                      Icon(Icons.chat_bubble_outline_rounded, size: 18.sp, color: subColor),
                      SizedBox(width: 6.w),
                      Text(
                        'Comment',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                          color: subColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


class _AboutTab extends StatelessWidget {
  final User user;
  final bool isDark;
  final Color cardColor;
  final Color textColor;
  final Color subColor;
  final Color borderColor;

  const _AboutTab({
    required this.user,
    required this.isDark,
    required this.cardColor,
    required this.textColor,
    required this.subColor,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(14.w),
      children: [
        Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: borderColor),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Personal Information',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                  color: textColor,
                ),
              ),
              SizedBox(height: 14.h),
              _infoTile(Icons.badge_outlined, 'Full Name', user.fullName, textColor, subColor, isDark),
              _infoTile(Icons.alternate_email_rounded, 'Username', '@${user.username}', textColor, subColor, isDark),
              _infoTile(Icons.email_outlined, 'Email Address', user.email, textColor, subColor, isDark),
              _infoTile(
                user.gender == 'male' ? Icons.male_rounded : Icons.female_rounded,
                'Gender',
                user.gender.isNotEmpty
                    ? user.gender[0].toUpperCase() + user.gender.substring(1)
                    : 'Not specified',
                textColor,
                subColor,
                isDark,
              ),
              _infoTile(Icons.fingerprint_rounded, 'User ID', '#${user.id}', textColor, subColor, isDark),
            ],
          ),
        ),
      ],
    );
  }

  Widget _infoTile(
    IconData icon,
    String label,
    String value,
    Color textColor,
    Color subColor,
    bool isDark,
  ) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: const Color(0xFF2563EB).withAlpha(isDark ? 30 : 20),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(icon, size: 18.sp, color: const Color(0xFF2563EB)),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11.5.sp,
                    color: subColor,
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 13.5.sp,
                    fontWeight: FontWeight.w600,
                    color: textColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


class _PhotosTab extends StatelessWidget {
  final bool isDark;

  const _PhotosTab({required this.isDark});

  static const _localPhotos = [
    'assets/images/Profile1.png',
    'assets/images/image1.png',
    'assets/images/sample1.jpg',
    'assets/images/avatar_profile.jpg',
    'assets/images/owl.jpg',
    'assets/images/Profile1.png',
    'assets/images/image1.png',
    'assets/images/sample1.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.all(12.w),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 8.w,
        mainAxisSpacing: 8.h,
      ),
      itemCount: _localPhotos.length,
      itemBuilder: (context, i) => ClipRRect(
        borderRadius: BorderRadius.circular(12.r),
        child: Image.asset(
          _localPhotos[i],
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}


class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;
  final bool isDark;
  final Color tabBg;
  final Color borderColor;

  _TabBarDelegate(
    this.tabBar, {
    required this.isDark,
    required this.tabBg,
    required this.borderColor,
  });

  @override
  double get minExtent => tabBar.preferredSize.height + 1;
  @override
  double get maxExtent => tabBar.preferredSize.height + 1;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      height: tabBar.preferredSize.height + 1,
      decoration: BoxDecoration(
        color: tabBg,
        border: Border(
          bottom: BorderSide(color: borderColor, width: 1),
        ),
      ),
      child: tabBar,
    );
  }

  @override
  bool shouldRebuild(_TabBarDelegate old) =>
      tabBar != old.tabBar || isDark != old.isDark;
}
