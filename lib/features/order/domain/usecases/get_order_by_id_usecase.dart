import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/base/base_usecase.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/features/order/domain/entities/order_entity.dart';
import 'package:tourism_kg/features/order/domain/repository/order_repository.dart';

class GetOrderByIdUseCase implements BaseUseCase<OrderEntity, int> {
  GetOrderByIdUseCase(this.repository);
  final OrderRepository repository;

  @override
  Future<Either<Failure, OrderEntity>> call(int params) {
    return repository.getOrderById(id: params);
  }
}
