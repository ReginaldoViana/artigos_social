class Post {
  final int id;
  final int userId;
  final String title;
  final String body;

  const Post({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
  });
}

class User {
  final int id;
  final String name;
  final String email;
  final String photoUrl;
  final int age;
  final List<String> interests;
  final int postsCount;

  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.photoUrl,
    required this.age,
    required this.interests,
    required this.postsCount,
  });
}
