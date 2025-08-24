import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/base/base_usecase.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/features/order/domain/entities/order_entity.dart';
import 'package:tourism_kg/features/order/domain/repository/order_repository.dart';

class GetOrdersUseCase implements BaseUseCase<List<OrderEntity>, NoParams> {
  GetOrdersUseCase(this.repository);
  final OrderRepository repository;

  @override
  Future<Either<Failure, List<OrderEntity>>> call(NoParams params) {
    return repository.getOrders();
  }
}
