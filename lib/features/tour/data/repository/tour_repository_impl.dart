import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/core/mixin/repository_error_handler.dart';
import 'package:tourism_kg/features/tour/data/datasources/tour_remote_data_source.dart';
import 'package:tourism_kg/features/tour/domain/entities/tour_entity.dart';
import 'package:tourism_kg/features/tour/domain/repository/tour_repository.dart';
import 'package:tourism_kg/features/tour/domain/usecases/create_tour_usecase.dart';

class TourRepositoryImpl with RepositoryErrorHandler implements TourRepository {
  TourRepositoryImpl({required this.remoteDataSource});
  final TourRemoteDataSource remoteDataSource;

  @override
  Future<Either<Failure, List<TourEntity>>> getTours() async {
    return handleRequest<List<TourEntity>>(remoteDataSource.getTours);
  }

  @override
  Future<Either<Failure, TourEntity>> createTour(
    CreateTourParams params,
  ) async {
    return handleRequest<TourEntity>(() => remoteDataSource.createTour(params));
  }
}
