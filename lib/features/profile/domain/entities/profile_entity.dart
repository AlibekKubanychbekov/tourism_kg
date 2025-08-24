import 'package:equatable/equatable.dart';

class UserProfile extends Equatable {
  const UserProfile({
    required this.id,
    required this.login,
    this.firstName,
    this.lastName,
    this.isVerified,
    this.phoneNumber,
    this.birthDate,
    this.rating,
    this.role,
    this.image,
    this.level,
    this.description,
  });
  final int id;
  final String login;
  final String? firstName;
  final String? lastName;
  final bool? isVerified;
  final String? role;
  final String? image;
  final double? rating;
  final String? level;
  final String? phoneNumber;
  final String? birthDate;
  final String? description;

  @override
  List<Object?> get props => [
    id,
    login,
    firstName,
    lastName,
    phoneNumber,
    role,
    image,
    rating,
    level,
    isVerified,
    birthDate,
    description,
  ];
}
