import 'package:get_it/get_it.dart';
import 'package:tourism_kg/core/base/base_di.dart';
import 'package:tourism_kg/features/tour/data/datasources/tour_remote_data_source.dart';
import 'package:tourism_kg/features/tour/data/repository/tour_repository_impl.dart';
import 'package:tourism_kg/features/tour/domain/repository/tour_repository.dart';
import 'package:tourism_kg/features/tour/domain/usecases/create_tour_usecase.dart';
import 'package:tourism_kg/features/tour/domain/usecases/get_tours_usecase.dart';
import 'package:tourism_kg/features/tour/presentation/bloc/tour_bloc.dart';

class TourDi extends BaseDi {
  @override
  void setup(GetIt di) {
    di
      ..registerFactory(() => TourBloc(getTours: di(), createTour: di()))
      ..registerFactory(() => GetToursUseCase(di()))
      ..registerFactory(() => CreateTourUseCase(di()))
      ..registerLazySingleton<TourRepository>(
        () => TourRepositoryImpl(remoteDataSource: di()),
      )
      ..registerLazySingleton<TourRemoteDataSource>(
        () => TourRemoteDataSourceImpl(dio: di()),
      );
  }
}
