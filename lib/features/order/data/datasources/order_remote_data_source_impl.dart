import 'package:dio/dio.dart';
import 'package:tourism_kg/features/order/data/datasources/order_remote_data_source.dart';
import 'package:tourism_kg/features/order/data/model/order_model.dart';
import 'package:tourism_kg/features/order/domain/usecases/create_order_usecase.dart';
import 'package:tourism_kg/features/order/domain/usecases/update_order_usecase.dart';

class OrderRemoteDataSourceImpl implements OrderRemoteDataSource {
  OrderRemoteDataSourceImpl({required this.dio});
  final Dio dio;

  @override
  Future<List<OrderModel>> getOrders() async {
    final response = await dio.get<List<dynamic>>('/order/');
    return response.data!
        .map((json) => OrderModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<OrderModel> getOrderById({required int id}) async {
    final response = await dio.get<Map<String, dynamic>>('/order/$id/');
    return OrderModel.fromJson(response.data!);
  }

  @override
  Future<void> createOrder(CreateOrderParams params) async {
    await dio.post<void>(
      '/order/',
      data: {'tour_date': params.tourDateId, 'quantity': params.quantity},
    );
  }

  @override
  Future<OrderModel> updateOrder({
    required int id,
    required UpdateOrderParams params,
  }) async {
    final response = await dio.patch<Map<String, dynamic>>(
      '/order/$id/',
      data: params.toJson(),
    );
    return OrderModel.fromJson(response.data!);
  }

  @override
  Future<void> deleteOrder({required int id}) async {
    await dio.delete<void>('/order/$id/');
  }
}
