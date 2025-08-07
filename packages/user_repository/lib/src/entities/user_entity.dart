class MyUserEntity {
  final String userId;
  final String email;
  final String username;

  MyUserEntity({
    required this.userId,
    required this.email,
    required this.username,
  });

  Map<String, dynamic> toDocument() {
    return {
      'userId': userId,
      'email': email,
      'username': username,
    };
  }

  static MyUserEntity fromDocument(Map<String, dynamic> doc) {
    return MyUserEntity(
      userId: doc['userId'],
      email: doc['email'],
      username: doc['username'],
    );
  }
}
