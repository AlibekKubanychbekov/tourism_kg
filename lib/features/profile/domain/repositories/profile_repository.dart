import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/features/profile/domain/entities/profile_entity.dart';
import 'package:tourism_kg/features/profile/domain/usecases/update_user_profile.dart'; // Импортируем параметры

abstract class ProfileRepository {
  Future<Either<Failure, UserProfile>> getUserProfile();
  Future<Either<Failure, UserProfile>> getUserById({required int id});
  Future<Either<Failure, UserProfile>> updateUserProfile(
    UpdateProfileParams params,
  );
  Future<Either<Failure, void>> deleteUserProfile({required int id});
}
