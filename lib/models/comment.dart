class Comment {
  final int id;
  final int postId;
  final String body;
  final int likes;
  final int userId;
  final String username;
  final String fullName;

  Comment({
    required this.id,
    required this.postId,
    required this.body,
    this.likes = 0,
    required this.userId,
    required this.username,
    required this.fullName,
  });


  factory Comment.fromJson(Map<String, dynamic> json) {
    final user = json['user'] as Map<String, dynamic>? ?? {};
    return Comment(
      id: (json['id'] as num?)?.toInt() ?? 0,
      postId: (json['postId'] as num?)?.toInt() ?? 0,
      body: json['body'] as String? ?? '',
      likes: (json['likes'] as num?)?.toInt() ?? 0,
      userId: (user['id'] as num?)?.toInt() ?? 0,
      username: user['username'] as String? ?? '',
      fullName: user['fullName'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'postId': postId,
    'body': body,
    'likes': likes,
    'user': {
      'id': userId,
      'username': username,
      'fullName': fullName,
    },
  };
}