class UpdateProfileRequestModel {
  final String fullName;
  final String email;
  final String phoneNumber;

  const UpdateProfileRequestModel({
    required this.fullName,
    required this.email,
    required this.phoneNumber,
  });

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'email': email,
      'phoneNumber': phoneNumber,
    };
  }
}