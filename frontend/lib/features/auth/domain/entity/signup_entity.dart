class SignupEntity {
  const SignupEntity({
    required this.message,
    required this.name,
    required this.email,
    required this.token,
  });
  final String name;
  final String email;
  final String token;
  final String message;
}
