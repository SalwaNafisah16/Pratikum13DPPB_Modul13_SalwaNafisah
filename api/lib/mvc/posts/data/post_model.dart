class PostModel {
  final int id;
  final String title;
  final String content;

  PostModel({
    required this.id,
    required this.title,
    required this.content,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['id'],
      title: json['title'],
      content: json['content'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'content': content,
    };
  }
}
