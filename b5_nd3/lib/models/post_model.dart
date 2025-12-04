class Post {
  final String id;
  final String imageUrl;
  final String description;
  final String userId;
  final DateTime createdAt;

  Post({
    required this.id,
    required this.imageUrl,
    required this.description,
    required this.userId,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'imageUrl': imageUrl,
    'description': description,
    'userId': userId,
    'createdAt': createdAt.toIso8601String(),
  };

  factory Post.fromJson(Map<String, dynamic> json) => Post(
    id: json['id'],
    imageUrl: json['imageUrl'],
    description: json['description'],
    userId: json['userId'],
    createdAt: DateTime.parse(json['createdAt']),
  );
}
