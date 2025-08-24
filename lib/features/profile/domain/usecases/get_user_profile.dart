import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/base/base_usecase.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/features/profile/domain/entities/profile_entity.dart';
import 'package:tourism_kg/features/profile/domain/repositories/profile_repository.dart';

class GetUserProfileUseCase implements BaseUseCase<UserProfile, NoParams> {
  GetUserProfileUseCase(this.repository);
  final ProfileRepository repository;

  @override
  Future<Either<Failure, UserProfile>> call(NoParams params) {
    return repository.getUserProfile();
  }
}
