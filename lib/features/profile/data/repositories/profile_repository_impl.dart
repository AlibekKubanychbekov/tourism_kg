import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/core/mixin/repository_error_handler.dart';
import 'package:tourism_kg/features/profile/data/datasources/profile_remote_data_source.dart';
import 'package:tourism_kg/features/profile/domain/entities/profile_entity.dart';
import 'package:tourism_kg/features/profile/domain/repositories/profile_repository.dart';
import 'package:tourism_kg/features/profile/domain/usecases/update_user_profile.dart';

class ValidationFailure extends Failure {
  const ValidationFailure(this.errors) : super('Validation Error');
  final Map<String, List<String>> errors;

  @override
  List<Object> get props => [errors];
}

class ProfileRepositoryImpl
    with RepositoryErrorHandler
    implements ProfileRepository {
  ProfileRepositoryImpl({required this.remoteDataSource});
  final ProfileRemoteDataSource remoteDataSource;

  @override
  Future<Either<Failure, UserProfile>> getUserProfile() {
    return handleRequest<UserProfile>(remoteDataSource.getUserProfile);
  }

  @override
  Future<Either<Failure, UserProfile>> updateUserProfile(
    UpdateProfileParams params,
  ) {
    return handleRequest<UserProfile>(
      () => remoteDataSource.updateUserProfile(params),
    );
  }

  @override
  Future<Either<Failure, UserProfile>> getUserById({required int id}) {
    return handleRequest<UserProfile>(
      () => remoteDataSource.getUserById(id: id),
    );
  }

  @override
  Future<Either<Failure, void>> deleteUserProfile({required int id}) {
    return handleRequest<void>(
      () => remoteDataSource.deleteUserProfile(id: id),
    );
  }
}
