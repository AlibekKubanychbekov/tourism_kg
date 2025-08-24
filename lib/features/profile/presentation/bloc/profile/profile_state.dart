part of 'profile_bloc.dart';

class ProfileState extends Equatable {
  const ProfileState({
    this.status = BaseStatus.initial,
    this.userProfile,
    this.validationErrors,
    this.errorMessage,
  });

  final BaseStatus status;
  final UserProfile? userProfile;
  final Map<String, List<String>>? validationErrors; // для ошибок полей
  final String? errorMessage; // для общих ошибок

  ProfileState copyWith({
    BaseStatus? status,
    UserProfile? userProfile,
    Map<String, List<String>>? validationErrors,
    String? errorMessage,
  }) {
    return ProfileState(
      status: status ?? this.status,
      userProfile: userProfile ?? this.userProfile,
      validationErrors: validationErrors ?? this.validationErrors,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    userProfile,
    validationErrors,
    errorMessage,
  ];
}
