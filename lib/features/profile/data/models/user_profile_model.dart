import 'package:tourism_kg/features/profile/domain/entities/profile_entity.dart';

class UserProfileModel extends UserProfile {
  const UserProfileModel({
    required super.id,
    required super.login,
    super.firstName,
    super.lastName,
    super.phoneNumber,
    super.birthDate,
    super.role,
    super.image,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      id: json['id'] as int,
      login: json['login'] as String,
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      phoneNumber: json['phone_number'] as String?,
      birthDate: json['birth_date'] as String?,
      role: json['role'] as String?,
      image: json['image'] as String?,
    );
  }
}
