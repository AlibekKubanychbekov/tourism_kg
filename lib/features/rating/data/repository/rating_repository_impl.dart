import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/core/mixin/repository_error_handler.dart';
import 'package:tourism_kg/features/rating/data/datasource/rating_remote_data_source.dart';
import 'package:tourism_kg/features/rating/domain/repository/rating_repository.dart';
import 'package:tourism_kg/features/rating/domain/usecases/rate_user_usecase.dart';

class RatingRepositoryImpl
    with RepositoryErrorHandler
    implements RatingRepository {
  RatingRepositoryImpl({required this.remoteDataSource});
  final RatingRemoteDataSource remoteDataSource;
  @override
  Future<Either<Failure, void>> rateUser(RateUserParams params) async {
    return handleRequest<void>(() => remoteDataSource.rateUser(params));
  }
}
