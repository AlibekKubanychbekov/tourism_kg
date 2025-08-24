import 'package:tourism_kg/core/base/base_bloc.dart';
import 'package:tourism_kg/core/base/base_usecase.dart';
import 'package:tourism_kg/features/tours/domain/entities/tour_entity.dart';
import 'package:tourism_kg/features/tours/domain/usecase/fetch_tours_usecase.dart';

class MainBloc extends BaseBloc<List<TourEntity>, NoParams> {
  MainBloc({required FetchToursUseCase fetchLocalBackUsecase})
    : super(fetchLocalBackUsecase);
}
