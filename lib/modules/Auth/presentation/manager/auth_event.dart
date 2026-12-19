part of 'auth_bloc.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();
}

class LogInEvent extends AuthEvent {
  final LoginEntity data;


  const LogInEvent({
    required this.data,
  });

  @override
  List<Object?> get props => [data];
}

class SignUpEvent extends AuthEvent {
  final SignUpEntity data;

  const SignUpEvent({required this.data});

  @override
  List<Object?> get props => [data];
}

class ForgetPasswordEvent extends AuthEvent {
  final ForgetPasswordEntity data;

  const ForgetPasswordEvent({required this.data});

  @override
  List<Object?> get props => [data];
}


class ResetPasswordEvent extends AuthEvent {
  final  ResetPasswordEntity data;

  const ResetPasswordEvent({required this.data});

  @override
  List<Object?> get props => [data];
}