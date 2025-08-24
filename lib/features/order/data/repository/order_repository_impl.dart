import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/core/mixin/repository_error_handler.dart';
import 'package:tourism_kg/features/order/data/datasources/order_remote_data_source.dart';
import 'package:tourism_kg/features/order/domain/entities/order_entity.dart';
import 'package:tourism_kg/features/order/domain/repository/order_repository.dart';
import 'package:tourism_kg/features/order/domain/usecases/create_order_usecase.dart';
import 'package:tourism_kg/features/order/domain/usecases/update_order_usecase.dart';

class OrderRepositoryImpl
    with RepositoryErrorHandler
    implements OrderRepository {
  OrderRepositoryImpl({required this.remoteDataSource});
  final OrderRemoteDataSource remoteDataSource;

  @override
  Future<Either<Failure, List<OrderEntity>>> getOrders() async {
    return handleRequest<List<OrderEntity>>(remoteDataSource.getOrders);
  }

  @override
  Future<Either<Failure, OrderEntity>> getOrderById({required int id}) async {
    return handleRequest<OrderEntity>(
      () => remoteDataSource.getOrderById(id: id),
    );
  }

  @override
  Future<Either<Failure, void>> createOrder(CreateOrderParams params) async {
    return handleRequest<void>(() => remoteDataSource.createOrder(params));
  }

  @override
  Future<Either<Failure, OrderEntity>> updateOrder({
    required int id,
    required UpdateOrderParams params,
  }) async {
    return handleRequest<OrderEntity>(
      () => remoteDataSource.updateOrder(id: id, params: params),
    );
  }

  @override
  Future<Either<Failure, void>> deleteOrder({required int id}) async {
    return handleRequest<void>(() => remoteDataSource.deleteOrder(id: id));
  }
}
