class UpdatePasswordEntity {
  const UpdatePasswordEntity({
    required this.message,
    required this.name,
    required this.email,
  });

  final String message;
  final String name;
  final String email;
}
