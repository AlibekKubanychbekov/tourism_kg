import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/features/tour/domain/entities/tour_entity.dart';
import 'package:tourism_kg/features/tour/domain/usecases/create_tour_usecase.dart';

abstract class TourRepository {
  Future<Either<Failure, List<TourEntity>>> getTours();
  Future<Either<Failure, TourEntity>> createTour(CreateTourParams params);
}
