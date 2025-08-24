import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/base/base_usecase.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/features/tours/domain/entities/tour_entity.dart';
import 'package:tourism_kg/features/tours/domain/repositories/tour_repository.dart';

class FetchToursUseCase implements BaseUseCase<List<TourEntity>, NoParams> {
  FetchToursUseCase({required this.repository});

  final TourRepository repository;

  @override
  Future<Either<Failure, List<TourEntity>>> call(NoParams params) {
    return repository.fetchTours();
  }
}
