import 'package:dio/dio.dart';
import 'package:tourism_kg/features/tour/data/models/tour_model.dart';
import 'package:tourism_kg/features/tour/domain/usecases/create_tour_usecase.dart';

abstract class TourRemoteDataSource {
  Future<List<TourModel>> getTours();
  Future<TourModel> createTour(CreateTourParams params);
}

class TourRemoteDataSourceImpl implements TourRemoteDataSource {
  TourRemoteDataSourceImpl({required this.dio});
  final Dio dio;

  @override
  Future<List<TourModel>> getTours() async {
    final response = await dio.get<List<dynamic>>('/tour/');
    return response.data!
        .map((json) => TourModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<TourModel> createTour(CreateTourParams params) async {
    final response = await dio.post<Map<String, dynamic>>(
      '/tour/',
      data: params.toJson(),
    );
    return TourModel.fromJson(response.data!);
  }
}
