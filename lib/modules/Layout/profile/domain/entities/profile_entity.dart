class ProfileEntity {
  final int id;
  final String fullName;
  final String email;
  final String phoneNumber;
  final String? imageUrl;
  final String role;
  final DateTime createdAt;

  const ProfileEntity({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    this.imageUrl,
    required this.role,
    required this.createdAt,
  });
}