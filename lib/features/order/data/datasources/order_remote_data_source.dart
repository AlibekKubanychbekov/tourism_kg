import 'package:tourism_kg/features/order/data/model/order_model.dart';
import 'package:tourism_kg/features/order/domain/usecases/create_order_usecase.dart';
import 'package:tourism_kg/features/order/domain/usecases/update_order_usecase.dart';

abstract class OrderRemoteDataSource {
  Future<List<OrderModel>> getOrders();
  Future<OrderModel> getOrderById({required int id});
  Future<void> createOrder(CreateOrderParams params);
  Future<OrderModel> updateOrder({
    required int id,
    required UpdateOrderParams params,
  });
  Future<void> deleteOrder({required int id});
}
