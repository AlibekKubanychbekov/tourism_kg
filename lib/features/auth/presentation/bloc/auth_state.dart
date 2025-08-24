part of 'auth_bloc.dart';

class AuthState extends Equatable {
  const AuthState({
    this.status = AuthStatus.unknown,
    this.email,
    this.telegramAuthUrl,
    this.message,
    this.otpCodeSent = false,
  });

  final AuthStatus status;
  final String? email;
  final String? message;
  final String? telegramAuthUrl;
  final bool otpCodeSent;

  AuthState copyWith({
    AuthStatus? status,
    String? email,
    String? message,
    String? telegramAuthUrl,
    bool? otpCodeSent,
  }) {
    return AuthState(
      status: status ?? this.status,
      email: email ?? this.email,
      message: message ?? this.message,
      telegramAuthUrl: telegramAuthUrl ?? this.telegramAuthUrl,
      otpCodeSent: otpCodeSent ?? this.otpCodeSent,
    );
  }

  @override
  List<Object?> get props => [
    status,
    email,
    message,
    telegramAuthUrl,
    otpCodeSent,
  ];
}
