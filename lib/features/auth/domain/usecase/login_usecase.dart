import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/base/base_usecase.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/features/auth/domain/repositories/auth_repository.dart';

class LoginUseCase implements BaseUseCase<void, LoginParams> {
  LoginUseCase({required AuthRepository repository}) : _repository = repository;
  final AuthRepository _repository;

  @override
  Future<Either<Failure, void>> call(LoginParams params) async {
    return _repository.login(email: params.email, password: params.password);
  }
}

class LoginParams extends Equatable {
  const LoginParams({required this.email, required this.password});
  final String email;
  final String password;

  @override
  List<Object> get props => [email, password];
}
