import 'package:dio/dio.dart';
import 'package:tourism_kg/features/rating/domain/usecases/rate_user_usecase.dart';

abstract class RatingRemoteDataSource {
  Future<void> rateUser(RateUserParams params);
}

class RatingRemoteDataSourceImpl implements RatingRemoteDataSource {
  RatingRemoteDataSourceImpl({required this.dio});
  final Dio dio;

  @override
  Future<void> rateUser(RateUserParams params) async {
    await dio.post<Map<String, dynamic>>(
      '/user/user-rating/',
      data: {'rated_user': params.ratedUserId, 'score': params.score},
    );
  }
}
