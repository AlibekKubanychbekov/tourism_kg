import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/features/rating/domain/usecases/rate_user_usecase.dart';

abstract class RatingRepository {
  Future<Either<Failure, void>> rateUser(RateUserParams params);
}
