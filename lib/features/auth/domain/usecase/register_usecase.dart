import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/base/base_usecase.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/features/auth/domain/repositories/auth_repository.dart';

class RegisterUseCase implements BaseUseCase<void, RegisterParams> {
  RegisterUseCase({required AuthRepository repository})
    : _repository = repository;
  final AuthRepository _repository;

  @override
  Future<Either<Failure, void>> call(RegisterParams params) async {
    return _repository.register(
      email: params.email,
      login: params.login,
      password: params.password,
    );
  }
}

class RegisterParams extends Equatable {
  const RegisterParams({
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
