
import 'faliure.dart';

class ServerFailure extends Failure {
  String? error;
  String? errorCode;
  String? message;

  Map<String, List<String>>? errors;

  ServerFailure({
    required super.statusCode,
    super.messageAr,
    super.messageEn,
    this.error,
    this.message,
    this.errorCode,
    this.errors,
  });
}
