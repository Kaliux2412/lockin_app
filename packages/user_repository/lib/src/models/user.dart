import 'package:user_repository/src/entities/user_entity.dart';

class MyUser {
  String userId;
  String email;
  String username;

  MyUser({
    required this.userId,
    required this.email,
    required this.username,
  });

  static final empty = MyUser(userId: '', email: '', username: '');

  bool get isEmpty => this == MyUser.empty;
  bool get isNotEmpty => this != MyUser.empty;

  MyUser copyWith({String? userId, String? email, String? username}) {
    return MyUser(
      userId: userId ?? this.userId,
      email: email ?? this.email,
      username: username ?? this.username,
    );
  }

  MyUserEntity toEntity() {
    return MyUserEntity(
      userId: userId,
      email: email,
      username: username,
    );
  }

  static MyUser fromEntity(MyUserEntity entity) {
    return MyUser(
      userId: entity.userId,
      email: entity.email,
      username: entity.username,
    );
  }
}
