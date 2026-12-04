// Registration result retains public user details and the newly issued session token.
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
