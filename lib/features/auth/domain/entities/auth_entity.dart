class AuthEntity {
  final String token;

  const AuthEntity({required this.token});

  bool get isAuthenticated => token.isNotEmpty;
}
