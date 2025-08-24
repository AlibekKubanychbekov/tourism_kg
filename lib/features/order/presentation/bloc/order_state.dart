part of 'order_bloc.dart';

enum OrderStatus { initial, loading, success, failure }

enum CreateOrderStatus { initial, creating, success, failure }

class OrderState extends Equatable {
  const OrderState({
    this.status = OrderStatus.initial,
    this.createStatus = CreateOrderStatus.initial,
    this.orders = const <OrderEntity>[],
    this.errorMessage,
  });

  final OrderStatus status;
  final CreateOrderStatus createStatus;
  final List<OrderEntity> orders;
  final String? errorMessage;

  OrderState copyWith({
    OrderStatus? status,
    CreateOrderStatus? createStatus,
    List<OrderEntity>? orders,
    String? errorMessage,
  }) {
    return OrderState(
      status: status ?? this.status,
      createStatus: createStatus ?? this.createStatus,
      orders: orders ?? this.orders,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, createStatus, orders, errorMessage];
}
