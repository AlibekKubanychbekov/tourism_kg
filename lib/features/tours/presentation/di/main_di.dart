import 'package:get_it/get_it.dart';
import 'package:tourism_kg/core/base/base_di.dart';
import 'package:tourism_kg/features/tours/data/datasources/tour_local_data_source.dart';
import 'package:tourism_kg/features/tours/data/repositories/tour_repository_impl.dart';
import 'package:tourism_kg/features/tours/domain/repositories/tour_repository.dart';
import 'package:tourism_kg/features/tours/domain/usecase/fetch_tours_usecase.dart';
import 'package:tourism_kg/features/tours/presentation/pages/home/bloc/main_bloc.dart';

class MainDi extends BaseDi {
  @override
  void setup(GetIt di) {
    di
      ..registerLazySingleton<TourRepository>(
        () => TourRepositoryImpl(remoteDataSource: di()),
      )
      ..registerLazySingleton<TourLocalDataSource>(
        () => TourLocalDataSourceImpl(),
      )
      ..registerFactory(
        () => FetchToursUseCase(
          repository: TourRepositoryImpl(remoteDataSource: di()),
        ),
      )
      ..registerFactory(() => MainBloc(fetchLocalBackUsecase: di()));
  }
}
