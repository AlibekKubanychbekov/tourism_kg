import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/base/base_usecase.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/features/profile/domain/entities/profile_entity.dart';
import 'package:tourism_kg/features/profile/domain/repositories/profile_repository.dart';

class GetUserByIdUseCase implements BaseUseCase<UserProfile, int> {
  GetUserByIdUseCase(this.repository);
  final ProfileRepository repository;

  @override
  Future<Either<Failure, UserProfile>> call(int id) =>
      repository.getUserById(id: id);
}
