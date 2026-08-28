import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../models/comment.dart';
import '../services/comment_service.dart';
import '../services/user_service.dart';


class CommentSheet extends StatefulWidget {
  final int postId;

  const CommentSheet({super.key, required this.postId});

  @override
  State<CommentSheet> createState() => _CommentSheetState();
}

class _CommentSheetState extends State<CommentSheet> {
  final CommentService _commentService = CommentService();
  final UserService _userService = UserService();
  final TextEditingController _inputController = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  late Future<List<Comment>> _commentsFuture;
  final List<Comment> _localComments = [];
  bool _isSending = false;

  @override
  void initState() {
    super.initState();
    _commentsFuture = _commentService.getComments(widget.postId);
  }

  @override
  void dispose() {
    _inputController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _sendComment() async {
    final text = _inputController.text.trim();
    if (text.isEmpty) return;

    setState(() => _isSending = true);
    try {
      final user = await _userService.getUser();
      final newComment = await _commentService.addComment(
        postId: widget.postId,
        body: text,
        userId: user.id,
      );
     
      setState(() {
        _localComments.add(newComment);
        _inputController.clear();
      });
    } catch (_) {
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Comment sent (demo mode)')),
        );
      }
     
      final text2 = _inputController.text.trim();
      if (text2.isNotEmpty) {
        setState(() {
          _localComments.add(Comment(
            id: DateTime.now().millisecondsSinceEpoch,
            postId: widget.postId,
            body: text,
            likes: 0,
            userId: 0,
            username: 'you',
            fullName: 'You',
          ));
          _inputController.clear();
        });
      }
    } finally {
      if (mounted) setState(() => _isSending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF1C1C1E) : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF1B2A4A);
    final subColor = isDark ? Colors.white54 : Colors.grey;

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.55,
      minChildSize: 0.3,
      maxChildSize: 0.92,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
          ),
          child: Column(
            children: [
              
              Padding(
                padding: EdgeInsets.only(top: 10.h, bottom: 4.h),
                child: Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: Colors.grey.withOpacity(0.4),
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                child: Text(
                  'Comments',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                    color: textColor,
                  ),
                ),
              ),
              const Divider(height: 1),
              
              Expanded(
                child: FutureBuilder<List<Comment>>(
                  future: _commentsFuture,
                  builder: (context, snapshot) {
                    List<Comment> allComments = [];

                    if (snapshot.connectionState == ConnectionState.waiting &&
                        _localComments.isEmpty) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (snapshot.hasError && _localComments.isEmpty) {
                      return Center(
                        child: Text(
                          'Failed to load comments.',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 13.sp,
                            color: subColor,
                          ),
                        ),
                      );
                    }

                    allComments = [
                      ...(snapshot.data ?? []),
                      ..._localComments,
                    ];

                    if (allComments.isEmpty) {
                      return Center(
                        child: Text(
                          'No comments yet. Be the first!',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 13.sp,
                            color: subColor,
                          ),
                        ),
                      );
                    }

                    return ListView.separated(
                      controller: scrollController,
                      padding: EdgeInsets.symmetric(
                          horizontal: 16.w, vertical: 8.h),
                      itemCount: allComments.length,
                      separatorBuilder: (_, __) => SizedBox(height: 12.h),
                      itemBuilder: (context, index) {
                        final c = allComments[index];
                        return _CommentTile(
                          comment: c,
                          isDark: isDark,
                          textColor: textColor,
                          subColor: subColor,
                        );
                      },
                    );
                  },
                ),
              ),
              const Divider(height: 1),
              
              SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: 12.w, vertical: 8.h),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 18.r,
                        backgroundColor: const Color(0xFF4A6CF7),
                        child: Icon(Icons.person,
                            size: 20.sp, color: Colors.white),
                      ),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: TextField(
                          controller: _inputController,
                          focusNode: _focusNode,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 13.sp,
                            color: textColor,
                          ),
                          decoration: InputDecoration(
                            hintText: 'Write a comment...',
                            hintStyle: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 13.sp,
                              color: subColor,
                            ),
                            filled: true,
                            fillColor: isDark
                                ? Colors.white.withOpacity(0.07)
                                : Colors.grey[100],
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 14.w, vertical: 10.h),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(24.r),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          onSubmitted: (_) => _sendComment(),
                        ),
                      ),
                      SizedBox(width: 6.w),
                      _isSending
                          ? SizedBox(
                              width: 24.w,
                              height: 24.w,
                              child: const CircularProgressIndicator(
                                  strokeWidth: 2),
                            )
                          : IconButton(
                              onPressed: _sendComment,
                              icon: Icon(
                                Icons.send_rounded,
                                color: const Color(0xFF1877F2),
                                size: 24.sp,
                              ),
                            ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _CommentTile extends StatelessWidget {
  final Comment comment;
  final bool isDark;
  final Color textColor;
  final Color subColor;

  const _CommentTile({
    required this.comment,
    required this.isDark,
    required this.textColor,
    required this.subColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
       
        CircleAvatar(
          radius: 18.r,
          backgroundColor: const Color(0xFF4A6CF7).withOpacity(0.15),
          child: Text(
            comment.fullName.isNotEmpty
                ? comment.fullName[0].toUpperCase()
                : '?',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF4A6CF7),
            ),
          ),
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding:
                    EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: isDark
                      ? Colors.white.withOpacity(0.06)
                      : Colors.grey[100],
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(16.r),
                    bottomLeft: Radius.circular(16.r),
                    bottomRight: Radius.circular(16.r),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      comment.fullName.isNotEmpty
                          ? comment.fullName
                          : comment.username,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                        color: textColor,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      comment.body,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.sp,
                        color: isDark ? Colors.white70 : Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
              if (comment.likes > 0)
                Padding(
                  padding: EdgeInsets.only(top: 4.h, left: 6.w),
                  child: Row(
                    children: [
                      Icon(Icons.thumb_up,
                          size: 11.sp, color: const Color(0xFF1877F2)),
                      SizedBox(width: 3.w),
                      Text(
                        comment.likes.toString(),
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11.sp,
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
    );
  }
}
