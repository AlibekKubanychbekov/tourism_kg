part of 'profile_bloc.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object> get props => [];
}

class ProfileFetched extends ProfileEvent {}

class ProfileUpdateSubmitted extends ProfileEvent {
  const ProfileUpdateSubmitted(this.params);
  final UpdateProfileParams params;

  @override
  List<Object> get props => [params];
}
