class ResetPasswordRequestModel {
  String? email;
  String? code;
  String? newPassword;

  ResetPasswordRequestModel({
    this.email,
    this.code,
    this.newPassword,
  });

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'code': code,
      'newPassword': newPassword,
    };
  }
}