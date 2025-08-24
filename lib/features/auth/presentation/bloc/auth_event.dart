part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object> get props => [];
}

class LoginSubmitted extends AuthEvent {
  const LoginSubmitted({required this.email, required this.password});
  final String email;
  final String password;

  @override
  List<Object> get props => [email, password];
}

class RegisterSubmitted extends AuthEvent {
  const RegisterSubmitted({
    required this.email,
    required this.login,
    required this.password,
  });
  final String email;
  final String login;
  final String password;

  @override
  List<Object> get props => [email, login, password];
}

class LoginWithTelegramSubmitted extends AuthEvent {
  const LoginWithTelegramSubmitted({
    required this.phoneNumber,
    required this.otp,
  });
  final String phoneNumber;
  final String otp;

  @override
  List<Object> get props => [phoneNumber, otp];
}

class TelegramAuthUrlRequested extends AuthEvent {}

class OtpSubmitted extends AuthEvent {
  const OtpSubmitted(this.otp);
  final String otp;

  @override
  List<Object> get props => [otp];
}

class TelegramOtpRequested extends AuthEvent {
  const TelegramOtpRequested(this.phoneNumber);
  final String phoneNumber;

  @override
  List<Object> get props => [phoneNumber];
}

class ForgotPasswordRequested extends AuthEvent {
  const ForgotPasswordRequested(this.email);
  final String email;

  @override
  List<Object> get props => [email];
}

class OtpScreenLoaded extends AuthEvent {}

class LogoutRequested extends AuthEvent {}
