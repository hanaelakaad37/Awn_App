class ForgotPasswordRequestModel {
  String? email;

  ForgotPasswordRequestModel({
    this.email,
  });

  Map<String, dynamic> toJson() {
    return {
      'email': email,
    };
  }
}