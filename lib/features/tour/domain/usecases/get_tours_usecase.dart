// get_tours_usecase.dart
import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/base/base_usecase.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/features/tour/domain/entities/tour_entity.dart';
import 'package:tourism_kg/features/tour/domain/repository/tour_repository.dart';

class GetToursUseCase implements BaseUseCase<List<TourEntity>, NoParams> {
  GetToursUseCase(this.repository);
  final TourRepository repository;
  @override
  Future<Either<Failure, List<TourEntity>>> call(NoParams params) =>
      repository.getTours();
}
