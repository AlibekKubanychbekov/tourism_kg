import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tourism_kg/core/base/base_usecase.dart';
import 'package:tourism_kg/features/tour/domain/entities/tour_entity.dart';
import 'package:tourism_kg/features/tour/domain/usecases/create_tour_usecase.dart';
import 'package:tourism_kg/features/tour/domain/usecases/get_tours_usecase.dart';

part 'tour_event.dart';
part 'tour_state.dart';

class TourBloc extends Bloc<TourEvent, TourState> {
  TourBloc({
    required GetToursUseCase getTours,
    required CreateTourUseCase createTour,
  }) : _getToursUseCase = getTours,
       _createTourUseCase = createTour,
       super(const TourState()) {
    on<ToursFetched>(_onToursFetched);
    on<TourCreated>(_onTourCreated);
  }
  final GetToursUseCase _getToursUseCase;
  final CreateTourUseCase _createTourUseCase;

  Future<void> _onToursFetched(
    ToursFetched event,
    Emitter<TourState> emit,
  ) async {
    emit(state.copyWith(status: TourStatus.loading));
    final result = await _getToursUseCase(NoParams());
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: TourStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (tours) => emit(state.copyWith(status: TourStatus.success, tours: tours)),
    );
  }

  Future<void> _onTourCreated(
    TourCreated event,
    Emitter<TourState> emit,
  ) async {
    emit(state.copyWith(createStatus: CreateTourStatus.creating));
    final result = await _createTourUseCase(event.params);
    result.fold(
      (failure) => emit(
        state.copyWith(
          createStatus: CreateTourStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (newTour) {
        emit(state.copyWith(createStatus: CreateTourStatus.success));
        add(ToursFetched());
      },
    );
  }
}
