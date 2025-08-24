import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/base/base_usecase.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/features/rating/domain/repository/rating_repository.dart';

class RateUserUseCase implements BaseUseCase<void, RateUserParams> {
  RateUserUseCase(this.repository);
  final RatingRepository repository;

  @override
  Future<Either<Failure, void>> call(RateUserParams params) {
    return repository.rateUser(params);
  }
}

class RateUserParams extends Equatable {
  const RateUserParams({required this.ratedUserId, required this.score});
  final int ratedUserId;
  final int score;

  @override
  List<Object> get props => [ratedUserId, score];
}
