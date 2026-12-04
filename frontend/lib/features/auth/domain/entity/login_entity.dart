// Login result used by presentation code after the repository stores the token.
class LoginEntity {
  const LoginEntity({required this.token, required this.message});
  final String token;
  final String message;
}
