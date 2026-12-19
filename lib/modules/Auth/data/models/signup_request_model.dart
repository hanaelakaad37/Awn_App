class SignupRequestModel {
  String? fullName;
  String? email;
  String? password;
  String? confirmPassword;
  String? phoneNumber;

  SignupRequestModel({
    this.fullName,
    this.email,
    this.password,
    this.confirmPassword,
    this.phoneNumber,
  });

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'email': email,
      'password': password,
      'confirmPassword': confirmPassword,
      'phoneNumber': phoneNumber,
    };
  }
}