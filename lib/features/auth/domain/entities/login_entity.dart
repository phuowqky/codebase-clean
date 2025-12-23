class LoginEntity {
  final String token;
  final String userId;
  final String email;
  final String userName;
  final int role;

  LoginEntity({
    required this.token,
    required this.userId,
    required this.email,
    required this.userName,
    required this.role,
  });
}
