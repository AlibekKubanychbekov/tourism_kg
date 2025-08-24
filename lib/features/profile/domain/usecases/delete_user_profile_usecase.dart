import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/base/base_usecase.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/features/profile/domain/repositories/profile_repository.dart';

class DeleteUserProfileUseCase implements BaseUseCase<void, int> {
  DeleteUserProfileUseCase(this.repository);
  final ProfileRepository repository;

  @override
  Future<Either<Failure, void>> call(int id) =>
      repository.deleteUserProfile(id: id);
}
