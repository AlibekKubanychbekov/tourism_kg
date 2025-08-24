// create_order_usecase.dart
import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/base/base_usecase.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/features/order/domain/repository/order_repository.dart';

class CreateOrderUseCase implements BaseUseCase<void, CreateOrderParams> {
  CreateOrderUseCase(this.repository);
  final OrderRepository repository;

  @override
  Future<Either<Failure, void>> call(CreateOrderParams params) {
    return repository.createOrder(params);
  }
}

class CreateOrderParams extends Equatable {
  const CreateOrderParams({required this.tourDateId, required this.quantity});
  final int tourDateId;
  final int quantity;

  @override
  List<Object> get props => [tourDateId, quantity];
}
