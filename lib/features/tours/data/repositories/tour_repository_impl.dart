import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/features/tours/data/datasources/tour_local_data_source.dart';
import 'package:tourism_kg/features/tours/domain/entities/tour_entity.dart';
import 'package:tourism_kg/features/tours/domain/repositories/tour_repository.dart';

class TourRepositoryImpl implements TourRepository {
  TourRepositoryImpl({required TourLocalDataSource remoteDataSource})
    : _remoteDataSource = remoteDataSource;
  final TourLocalDataSource _remoteDataSource;

  @override
  Future<Either<Failure, List<TourEntity>>> fetchTours() async {
    try {
      final tours = await _remoteDataSource.fetchTours();
      return Right(tours);
    } catch (e) {
      return Left(ServerFailure('Не удалось загрузить туры: $e'));
    }
  }
}
