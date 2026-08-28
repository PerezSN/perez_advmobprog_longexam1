class Post {
  final int id;
  final int userId;
  final String title;
  final String body;
  final List<String> tags;
  int likes;
  final int dislikes;
  final int views;

  Post({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
    required this.tags,
    required this.likes,
    required this.dislikes,
    required this.views,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    final reactions = json['reactions'] as Map<String, dynamic>? ?? {};
    return Post(
      id: (json['id'] as num?)?.toInt() ?? 0,
      userId: (json['userId'] as num?)?.toInt() ?? 0,
      title: json['title'] as String? ?? '',
      body: json['body'] as String? ?? '',
      tags: (json['tags'] as List<dynamic>?)
              ?.map((t) => t.toString())
              .toList() ??
          [],
      likes: (reactions['likes'] as num?)?.toInt() ??
          (json['likes'] as num?)?.toInt() ??
          0,
      dislikes: (reactions['dislikes'] as num?)?.toInt() ??
          (json['dislikes'] as num?)?.toInt() ??
          0,
      views: (json['views'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'userId': userId,
    'title': title,
    'body': body,
    'tags': tags,
    'reactions': {
      'likes': likes,
      'dislikes': dislikes,
    },
    'views': views,
  };
}