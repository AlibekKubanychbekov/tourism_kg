import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/base/base_usecase.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/features/auth/domain/repositories/auth_repository.dart';

class LogoutUseCase implements BaseUseCase<void, NoParams> {
  LogoutUseCase({required AuthRepository repository})
    : _repository = repository;
  final AuthRepository _repository;

  @override
  Future<Either<Failure, void>> call(NoParams params) async {
    return _repository.logout();
  }
}
