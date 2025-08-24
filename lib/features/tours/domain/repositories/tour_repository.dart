import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/features/tours/domain/entities/tour_entity.dart';

abstract class TourRepository {
  Future<Either<Failure, List<TourEntity>>> fetchTours();
}
