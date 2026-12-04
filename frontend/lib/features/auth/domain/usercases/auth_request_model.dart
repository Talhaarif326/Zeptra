// Domain inputs stay independent of JSON serialization and the HTTP client.
class SignupParams {
  const SignupParams({
    required this.name,
    required this.email,
    required this.password,
    required this.confirmPassword,
  });
  final String name;
  final String email;
  final String password;
  final String confirmPassword;
}

class LoginParams {
  const LoginParams({required this.email, required this.password});
  final String email;
  final String password;
}
