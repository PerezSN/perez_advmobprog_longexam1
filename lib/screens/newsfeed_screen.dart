import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../models/post.dart';
import '../services/post_service.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final PostService _postService = PostService();
  final List<Post> _posts = [];
  bool _isLoading = false;
  bool _hasMore = true;
  int _skip = 0;
  static const int _limit = 15;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _fetchPosts();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 300 &&
        !_isLoading &&
        _hasMore) {
      _fetchPosts();
    }
  }

  Future<void> _fetchPosts() async {
    if (_isLoading) return;
    setState(() => _isLoading = true);
    try {
      final newPosts = await _postService.getPosts(limit: _limit, skip: _skip);
      setState(() {
        _posts.addAll(newPosts);
        _skip += newPosts.length;
        _hasMore = newPosts.length == _limit;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to load posts: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _refresh() async {
    setState(() {
      _posts.clear();
      _skip = 0;
      _hasMore = true;
    });
    await _fetchPosts();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF0F141C) : const Color(0xFFF6F8FC);
    final subColor = isDark ? const Color(0xFF8E9BB0) : const Color(0xFF6B7A90);

    if (_posts.isEmpty && _isLoading) {
      return Container(
        color: bgColor,
        child: const Center(
          child: CircularProgressIndicator(color: Color(0xFF2563EB)),
        ),
      );
    }

    if (_posts.isEmpty && !_isLoading) {
      return Container(
        color: bgColor,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.article_outlined, size: 48.sp, color: subColor),
              SizedBox(height: 12.h),
              Text(
                'No posts found.',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 14.sp,
                  color: subColor,
                ),
              ),
              SizedBox(height: 12.h),
              ElevatedButton(
                onPressed: _refresh,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2563EB),
                ),
                child: const Text('Refresh', style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      );
    }

    return Container(
      color: bgColor,
      child: RefreshIndicator(
        onRefresh: _refresh,
        color: const Color(0xFF2563EB),
        child: ListView.builder(
          controller: _scrollController,
          padding: EdgeInsets.only(top: 8.h, bottom: 20.h),
          itemCount: _posts.length + (_hasMore ? 1 : 0),
          itemBuilder: (context, index) {
            if (index == _posts.length) {
              return Padding(
                padding: EdgeInsets.all(16.h),
                child: const Center(
                  child: CircularProgressIndicator(color: Color(0xFF2563EB)),
                ),
              );
            }
            return NewsFeedCard(post: _posts[index]);
          },
        ),
      ),
    );
  }
}