class CommentModel {
  final int id;
  final int postId;
  final String author;
  final String content;
  final String date;

  const CommentModel({
    required this.id,
    required this.postId,
    required this.author,
    required this.content,
    required this.date,
  });

  factory CommentModel.fromJson(Map<String, dynamic> json) {
    return CommentModel(
      id: json['id'] as int,
      postId: json['postId'] as int,
      author: json['author'] as String,
      content: json['content'] as String,
      date: json['date'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'postId': postId,
      'author': author,
      'content': content,
      'date': date,
    };
  }
}
