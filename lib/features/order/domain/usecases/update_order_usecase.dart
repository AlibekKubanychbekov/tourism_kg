import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/base/base_usecase.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/features/order/domain/entities/order_entity.dart';
import 'package:tourism_kg/features/order/domain/repository/order_repository.dart';

class UpdateOrderUseCase
    implements BaseUseCase<OrderEntity, UpdateOrderParamsWrapper> {
  UpdateOrderUseCase(this.repository);
  final OrderRepository repository;

  @override
  Future<Either<Failure, OrderEntity>> call(UpdateOrderParamsWrapper params) {
    return repository.updateOrder(id: params.id, params: params.data);
  }
}

class UpdateOrderParamsWrapper extends Equatable {
  const UpdateOrderParamsWrapper({required this.id, required this.data});
  final int id;
  final UpdateOrderParams data;

  @override
  List<Object> get props => [id, data];
}

// Класс с данными, которые можно обновить
class UpdateOrderParams extends Equatable {
  final int? tourDateId;
  final int? quantity;
  const UpdateOrderParams({this.tourDateId, this.quantity});

  Map<String, dynamic> toJson() =>
      {'tour_date': tourDateId, 'quantity': quantity}
        ..removeWhere((key, value) => value == null); // Убираем null поля

  @override
  List<Object?> get props => [tourDateId, quantity];
}
