part of 'profile_detail_bloc.dart';

abstract class ProfileDetailEvent extends Equatable {
  const ProfileDetailEvent();

  @override
  List<Object> get props => [];
}

class ProfileDetailFetched extends ProfileDetailEvent {
  const ProfileDetailFetched(this.id);
  final int id;

  @override
  List<Object> get props => [id];
}

class ProfileDeleted extends ProfileDetailEvent {
  const ProfileDeleted(this.id);
  final int id;

  @override
  List<Object> get props => [id];
}

class UserRated extends ProfileDetailEvent {
  const UserRated({required this.ratedUserId, required this.score});
  final int ratedUserId;
  final int score;
  @override
  List<Object> get props => [ratedUserId, score];
}
