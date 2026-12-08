// Login result used by presentation code after the repository stores the token.
class ResetPasswordEntity {
  const ResetPasswordEntity({
    required this.token,
    required this.message,
    required this.name,
    required this.email,
  });
  final String token;
  final String message;
  final String name;
  final String email;
}
