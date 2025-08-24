part of 'tour_bloc.dart';

enum TourStatus { initial, loading, success, failure }

enum CreateTourStatus { initial, creating, success, failure }

class TourState extends Equatable {
  const TourState({
    this.status = TourStatus.initial,
    this.createStatus = CreateTourStatus.initial,
    this.tours = const <TourEntity>[],
    this.errorMessage,
  });

  final TourStatus status;
  final CreateTourStatus createStatus;
  final List<TourEntity> tours;
  final String? errorMessage;

  TourState copyWith({
    TourStatus? status,
    CreateTourStatus? createStatus,
    List<TourEntity>? tours,
    String? errorMessage,
  }) {
    return TourState(
      status: status ?? this.status,
      createStatus: createStatus ?? this.createStatus,
      tours: tours ?? this.tours,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, createStatus, tours, errorMessage];
}
