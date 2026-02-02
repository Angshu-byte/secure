import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:otpgenerate/core/error/failures.dart';
import 'package:otpgenerate/core/usecases/usecase.dart';
import 'package:otpgenerate/features/auth/domain/entity/user_entity.dart';
import 'package:otpgenerate/features/auth/domain/usecases/check_auth_usecase.dart';
import 'package:otpgenerate/features/auth/domain/usecases/get_current_user_usecase.dart';
import 'package:otpgenerate/features/auth/domain/usecases/login_usecase.dart';
import 'package:otpgenerate/features/auth/domain/usecases/logout_usecase.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUsecase loginUsecase;
  final LogoutUsecase logoutUsecase;
  final GetCurrentUserUsecase getCurrentUserUsecase;
  final CheckAuthUsecase checkAuthUsecase;

  AuthBloc({
    required this.loginUsecase,
    required this.logoutUsecase,
    required this.getCurrentUserUsecase,
    required this.checkAuthUsecase,
  }) : super(AuthInitial()) {
    on<AuthLoginRequested>(_onAuthLoginRequested);
    on<AuthLogoutRequested>(_onAuthLogoutRequested);
    on<AuthCheckRequested>(_onAuthCheckRequested);
  }

  Future _onAuthCheckRequested(
    AuthCheckRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await checkAuthUsecase(NoParams());

    await result.fold(
      (left) {
        emit(AuthUnauthenticated());
      },
      (right) async {
        if (right) {
          final userResult = await getCurrentUserUsecase(NoParams());
          await userResult.fold(
            (l) {
              emit(AuthUnauthenticated());
            },
            (r) {
              if (r != null) {
                emit(AuthAuthenticated(userEntity: r));
              } else {
                emit(AuthUnauthenticated());
              }
            },
          );
        } else {
          emit(AuthUnauthenticated());
        }
      },
    );
  }

  Future _onAuthLoginRequested(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final result = await loginUsecase(
      LoginParams(email: event.email, password: event.password),
    );

    result.fold(
      (l) {
        String message = 'Auth error';
        if (l is InvalidCredentialsFailure) {
          message = 'Wrong email or password';
        } else if (l is ServerFailure) {
          message = 'Server failure';
        }
        emit(AuthError(message: message));
      },
      (r) {
        emit(AuthAuthenticated(userEntity: r));
      },
    );
  }

  Future _onAuthLogoutRequested(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final result = await logoutUsecase(NoParams());

    result.fold(
      (l) {
        emit(AuthError(message: 'Logout error'));
      },
      (r) {
        emit(AuthUnauthenticated());
      },
    );
  }
}
