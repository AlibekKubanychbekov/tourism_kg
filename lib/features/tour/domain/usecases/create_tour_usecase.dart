// create_tour_usecase.dart
import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/base/base_usecase.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/features/tour/domain/entities/tour_entity.dart';
import 'package:tourism_kg/features/tour/domain/repository/tour_repository.dart';

class CreateTourUseCase implements BaseUseCase<TourEntity, CreateTourParams> {
  CreateTourUseCase(this.repository);
  final TourRepository repository;

  @override
  Future<Either<Failure, TourEntity>> call(CreateTourParams params) =>
      repository.createTour(params);
}

class CreateTourParams extends Equatable {
  const CreateTourParams({
    required this.title,
    required this.description,
    required this.price,
    required this.place,
  });
  final String title;
  final String description;
  final int price;
  final String place;

  Map<String, dynamic> toJson() => {
    'title': title,
    'description': description,
    'price': price,
    'place': place,
  };

  @override
  List<Object?> get props => [title, description, price, place];
}
