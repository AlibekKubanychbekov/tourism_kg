import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/features/order/domain/entities/order_entity.dart';
import 'package:tourism_kg/features/order/domain/usecases/create_order_usecase.dart';
import 'package:tourism_kg/features/order/domain/usecases/update_order_usecase.dart';

abstract class OrderRepository {
  Future<Either<Failure, List<OrderEntity>>> getOrders();
  Future<Either<Failure, OrderEntity>> getOrderById({required int id});
  Future<Either<Failure, void>> createOrder(CreateOrderParams params);
  Future<Either<Failure, OrderEntity>> updateOrder({
    required int id,
    required UpdateOrderParams params,
  });
  Future<Either<Failure, void>> deleteOrder({required int id});
}
