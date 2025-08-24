import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/base/base_usecase.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/features/order/domain/repository/order_repository.dart';

class DeleteOrderUseCase implements BaseUseCase<void, int> {
  DeleteOrderUseCase(this.repository);
  final OrderRepository repository;

  @override
  Future<Either<Failure, void>> call(int params) {
    return repository.deleteOrder(id: params);
  }
}
