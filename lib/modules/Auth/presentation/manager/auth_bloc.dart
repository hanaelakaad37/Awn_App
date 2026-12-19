import 'package:awn/modules/Auth/domain/entities/forget_password_entity.dart';
import 'package:awn/modules/Auth/domain/entities/reset_password_entity.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:get_it/get_it.dart';

import 'package:awn/core/network/api_results.dart';

import 'package:awn/modules/Auth/domain/entities/login_entity.dart';
import 'package:awn/modules/Auth/domain/entities/signup_entity.dart';

import 'package:awn/modules/Auth/domain/use_cases/login_use_case.dart';
import 'package:awn/modules/Auth/domain/use_cases/signup_use_case.dart';
import 'package:awn/modules/Auth/domain/use_cases/forget_password_use_case.dart';
import 'package:awn/modules/Auth/domain/use_cases/reset_password_use_case.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<LogInEvent>(_onSignInEvent);
    on<SignUpEvent>(_onSignUpEvent);
    on<ForgetPasswordEvent>(_onForgetPasswordEvent);
    on<ResetPasswordEvent>(_onResetPasswordEvent);
  }


  Future<void> _onSignInEvent(
      LogInEvent event,
      Emitter<AuthState> emit,
      ) async {
    emit(AuthLoading());

    final result = await GetIt.I<LoginUseCase>()(
      data: event.data,
    );

    if (result is SuccessRequest<bool>) {
      emit(AuthSuccess());
    } else if (result is FailureRequest) {
      emit(AuthError(result.exception.message ?? 'Login failed'));
    }
  }


  Future<void> _onSignUpEvent(
      SignUpEvent event,
      Emitter<AuthState> emit,
      ) async {
    emit(AuthLoading());

    final result = await GetIt.I<SignupUseCase>()(
      data: event.data,
    );

    if (result is SuccessRequest<bool>) {
      emit(AuthSuccess());
    } else if (result is FailureRequest) {
      emit(AuthError(result.exception.message ?? 'Sign up failed'));
    }
  }


  Future<void> _onForgetPasswordEvent(
      ForgetPasswordEvent event,
      Emitter<AuthState> emit,
      ) async {
    emit(AuthLoading());

    final result = await GetIt.I<ForgetPasswordUseCase>()(
      data: event.data,
    );

    if (result is SuccessRequest<bool>) {
      emit(AuthSuccess());
    } else if (result is FailureRequest) {
      emit(AuthError(result.exception.message ?? 'Failed to send code'));
    }
  }


  Future<void> _onResetPasswordEvent(
      ResetPasswordEvent event,
      Emitter<AuthState> emit,
      ) async {
    emit(AuthLoading());

    final result = await GetIt.I<ResetPasswordUseCase>()(
      data: event.data,
    );

    if (result is SuccessRequest<bool>) {
      emit(AuthSuccess());
    } else if (result is FailureRequest) {
      emit(AuthError(result.exception.message ?? 'Failed to reset password'));
    }
  }
}