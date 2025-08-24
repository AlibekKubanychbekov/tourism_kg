part of 'tour_bloc.dart';

abstract class TourEvent extends Equatable {
  const TourEvent();

  @override
  List<Object> get props => [];
}

class ToursFetched extends TourEvent {}

class TourCreated extends TourEvent {
  const TourCreated(this.params);
  final CreateTourParams params;

  @override
  List<Object> get props => [params];
}
