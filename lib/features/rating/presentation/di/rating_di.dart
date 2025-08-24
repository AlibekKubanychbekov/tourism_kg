import 'package:get_it/get_it.dart';
import 'package:tourism_kg/core/base/base_di.dart';
import 'package:tourism_kg/features/rating/data/datasource/rating_remote_data_source.dart';
import 'package:tourism_kg/features/rating/data/repository/rating_repository_impl.dart';
import 'package:tourism_kg/features/rating/domain/repository/rating_repository.dart';
import 'package:tourism_kg/features/rating/domain/usecases/rate_user_usecase.dart';

class RatingDi extends BaseDi {
  @override
  void setup(GetIt di) {
    di
      ..registerFactory(() => RateUserUseCase(di()))
      ..registerLazySingleton<RatingRepository>(
        () => RatingRepositoryImpl(remoteDataSource: di()),
      )
      ..registerLazySingleton<RatingRemoteDataSource>(
        () => RatingRemoteDataSourceImpl(dio: di()),
      );
  }
}
