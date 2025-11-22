class PostModel {
  List<Post> posts = [];
  PostModel({required this.posts});

  factory PostModel.fromJson(Map<String, dynamic> json) {
    List<Post> temp = json["results"].map<Post>((pos) {
      return Post(
        id: pos["id"],
        content: pos["content"],
        name: pos["userName"],
        createdAt: pos["createdAt"],
      );
    }).toList();

    return PostModel(posts: temp);
  }
}

class Post {
  final int id;
  final String content;
  final String name;
  final String createdAt;

  Post({
    required this.id,
    required this.content,
    required this.name,
    required this.createdAt,
  });
}class PostModel1 {
  final int id;
  final String content;
  final String createdAt;
  final int userId;

  PostModel1({
    required this.id,
    required this.content,
    required this.createdAt,
    required this.userId,
  });

  factory PostModel1.fromJson(Map<String, dynamic> json) {
    return PostModel1(
      id: json["id"],
      content: json["content"],
      createdAt: json["createdAt"],
      userId: json["userId"],
    );
  }
}