import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tourism_kg/core/base/base_usecase.dart';
import 'package:tourism_kg/core/enum/enum.dart';
import 'package:tourism_kg/features/auth/domain/usecase/forgot_password_usecase.dart';
import 'package:tourism_kg/features/auth/domain/usecase/get_otp_email_usecase.dart';
import 'package:tourism_kg/features/auth/domain/usecase/get_telegram_auth_url_usecase.dart';
import 'package:tourism_kg/features/auth/domain/usecase/login_usecase.dart';
import 'package:tourism_kg/features/auth/domain/usecase/login_with_telegram_usecase.dart';
import 'package:tourism_kg/features/auth/domain/usecase/logout_usecase.dart';
import 'package:tourism_kg/features/auth/domain/usecase/register_usecase.dart';
import 'package:tourism_kg/features/auth/domain/usecase/request_telegram_otp_usecase.dart';
import 'package:tourism_kg/features/auth/domain/usecase/verify_otp_usecase.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({
    required LoginUseCase loginUseCase,
    required RegisterUseCase registerUseCase,
    required LogoutUseCase logoutUseCase,
    required VerifyOtpUseCase verifyOtpUseCase,
    required GetOtpEmailUseCase getOtpEmailUseCase,
    required GetTelegramAuthUrlUseCase getTelegramAuthUrlUseCase,
    required LoginWithTelegramUseCase loginWithTelegramUseCase,
    required RequestTelegramOtpUseCase requestTelegramOtpUseCase,
    required ForgotPasswordUseCase forgotPasswordUseCase,
  }) : _loginUseCase = loginUseCase,
       _registerUseCase = registerUseCase,
       _logoutUseCase = logoutUseCase,
       _verifyOtpUseCase = verifyOtpUseCase,
       _getOtpEmailUseCase = getOtpEmailUseCase,
       _getTelegramAuthUrlUseCase = getTelegramAuthUrlUseCase,
       _loginWithTelegramUseCase = loginWithTelegramUseCase,
       _requestTelegramOtpUseCase = requestTelegramOtpUseCase,
       _forgotPasswordUseCase = forgotPasswordUseCase,
       super(const AuthState()) {
    on<LoginSubmitted>(_onLoginSubmitted);
    on<RegisterSubmitted>(_onRegisterSubmitted);
    on<LogoutRequested>(_onLogoutRequested);
    on<OtpSubmitted>(_onOtpSubmitted);
    on<OtpScreenLoaded>(_onOtpScreenLoaded);
    on<TelegramAuthUrlRequested>(_onTelegramAuthUrlRequested);
    on<TelegramOtpRequested>(_onTelegramOtpRequested);
    on<LoginWithTelegramSubmitted>(_onLoginWithTelegramSubmitted);
    on<ForgotPasswordRequested>(_onForgotPasswordRequested);
  }
  final LoginUseCase _loginUseCase;
  final RegisterUseCase _registerUseCase;
  final LogoutUseCase _logoutUseCase;
  final VerifyOtpUseCase _verifyOtpUseCase;
  final GetOtpEmailUseCase _getOtpEmailUseCase;
  final GetTelegramAuthUrlUseCase _getTelegramAuthUrlUseCase;
  final LoginWithTelegramUseCase _loginWithTelegramUseCase;
  final RequestTelegramOtpUseCase _requestTelegramOtpUseCase;
  final ForgotPasswordUseCase _forgotPasswordUseCase;

  Future<void> _onLoginSubmitted(
    LoginSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));
    final result = await _loginUseCase(
      LoginParams(email: event.email, password: event.password),
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: AuthStatus.unauthenticated,
          message: failure.message,
        ),
      ),
      (_) => emit(state.copyWith(status: AuthStatus.authenticated)),
    );
  }

  Future<void> _onRegisterSubmitted(
    RegisterSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));
    final result = await _registerUseCase(
      RegisterParams(
        email: event.email,
        login: event.login,
        password: event.password,
      ),
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: AuthStatus.unauthenticated,
          message: failure.message,
        ),
      ),
      (_) => emit(state.copyWith(status: AuthStatus.awaitingOtpVerification)),
    );
  }

  Future<void> _onOtpSubmitted(
    OtpSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));
    final result = await _verifyOtpUseCase(VerifyOtpParams(otp: event.otp));
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: AuthStatus.awaitingOtpVerification,
          message: failure.message,
        ),
      ),
      (_) => emit(state.copyWith(status: AuthStatus.authenticated)),
    );
  }

  Future<void> _onOtpScreenLoaded(
    OtpScreenLoaded event,
    Emitter<AuthState> emit,
  ) async {
    final result = await _getOtpEmailUseCase(NoParams());
    result.fold((failure) {
      log('Failed to get OTP email: ${failure.message}');
    }, (email) => emit(state.copyWith(email: email)));
  }

  Future<void> _onTelegramAuthUrlRequested(
    TelegramAuthUrlRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));
    final result = await _getTelegramAuthUrlUseCase(NoParams());
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: AuthStatus.unauthenticated,
          message: failure.message,
        ),
      ),
      (url) => emit(
        state.copyWith(status: AuthStatus.unknown, telegramAuthUrl: url),
      ),
    );
  }

  Future<void> _onTelegramOtpRequested(
    TelegramOtpRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));
    final result = await _requestTelegramOtpUseCase(
      RequestTelegramOtpParams(phoneNumber: event.phoneNumber),
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: AuthStatus.unauthenticated,
          message: failure.message,
        ),
      ),
      (_) => emit(
        state.copyWith(status: AuthStatus.unauthenticated, otpCodeSent: true),
      ),
    );
  }

  Future<void> _onLoginWithTelegramSubmitted(
    LoginWithTelegramSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));
    final result = await _loginWithTelegramUseCase(
      LoginWithTelegramParams(phoneNumber: event.phoneNumber, otp: event.otp),
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: AuthStatus.unauthenticated,
          message: failure.message,
        ),
      ),
      (_) => emit(state.copyWith(status: AuthStatus.authenticated)),
    );
  }

  Future<void> _onForgotPasswordRequested(
    ForgotPasswordRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));
    final result = await _forgotPasswordUseCase(event.email);
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: AuthStatus.unauthenticated,
          message: failure.message,
        ),
      ),
      (_) => emit(state.copyWith(status: AuthStatus.passwordResetLinkSent)),
    );
  }

  Future<void> _onLogoutRequested(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    await _logoutUseCase(NoParams());
    emit(const AuthState(status: AuthStatus.unauthenticated));
  }
}
