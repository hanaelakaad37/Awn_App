class ResetPasswordEntity {
  final String email;
  final String code;
  final String newPassword;

  ResetPasswordEntity({
    required this.email,
    required this.code,
    required this.newPassword,
  });
}