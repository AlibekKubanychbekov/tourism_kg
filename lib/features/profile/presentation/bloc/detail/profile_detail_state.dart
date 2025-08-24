part of 'profile_detail_bloc.dart';

class ProfileDetailState extends Equatable {
  const ProfileDetailState({
    this.status = ProfileDetailStatus.initial,
    this.user,
    this.message,
  });

  final ProfileDetailStatus status;
  final UserProfile? user;
  final String? message;

  ProfileDetailState copyWith({
    ProfileDetailStatus? status,
    UserProfile? user,
    String? message,
  }) {
    return ProfileDetailState(
      status: status ?? this.status,
      user: user ?? this.user,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [status, user, message];
}
