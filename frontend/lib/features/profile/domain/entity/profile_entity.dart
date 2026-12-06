class ProfileEntity {
  const ProfileEntity({
    required this.name,
    required this.email,
    required this.role,
    required this.message,
  });
  final String message;
  final String name;
  final String email;
  final String role;
}
