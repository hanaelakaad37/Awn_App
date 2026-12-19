class AuthResponseModel {
  final String token;
  final DateTime expiresAt;
  final String refreshToken;
  final DateTime refreshTokenExpiresAt;
  final String? imageUrl;
  final int userId;
  final String fullName;
  final String email;
  final String role;

  AuthResponseModel({
    required this.token,
    required this.expiresAt,
    required this.refreshToken,
    required this.refreshTokenExpiresAt,
    this.imageUrl,
    required this.userId,
    required this.fullName,
    required this.email,
    required this.role,
  });

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseModel(
      token: json['token'],
      expiresAt: DateTime.parse(json['expiresAt']),
      refreshToken: json['refreshToken'],
      refreshTokenExpiresAt:
      DateTime.parse(json['refreshTokenExpiresAt']),
      imageUrl: json['imageUrl'],
      userId: json['userId'],
      fullName: json['fullName'],
      email: json['email'],
      role: json['role'],
    );
  }
}