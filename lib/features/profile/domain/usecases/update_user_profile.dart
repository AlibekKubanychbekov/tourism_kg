import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/base/base_usecase.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/features/profile/domain/entities/profile_entity.dart';
import 'package:tourism_kg/features/profile/domain/repositories/profile_repository.dart';

class UpdateUserProfileUseCase
    implements BaseUseCase<UserProfile, UpdateProfileParams> {
  UpdateUserProfileUseCase(this.repository);
  final ProfileRepository repository;

  @override
  Future<Either<Failure, UserProfile>> call(UpdateProfileParams params) {
    return repository.updateUserProfile(params);
  }
}

class UpdateProfileParams extends Equatable {
  const UpdateProfileParams({
    required this.login,
    this.firstName,
    this.lastName,
    this.phoneNumber,
    this.birthDate,
  });

  final String login;
  final String? firstName;
  final String? lastName;
  final String? phoneNumber;
  final String? birthDate;

  Map<String, dynamic> toJson() => {
    'login': login,
    'first_name': firstName,
    'last_name': lastName,
    'phone_number': phoneNumber,
    'birth_date': birthDate,
  }..removeWhere((key, value) => value == null);

  @override
  List<Object?> get props => [
    login,
    firstName,
    lastName,
    phoneNumber,
    birthDate,
  ];
}
