part of 'order_bloc.dart';

abstract class OrderEvent extends Equatable {
  const OrderEvent();

  @override
  List<Object> get props => [];
}

class OrdersFetched extends OrderEvent {}

class OrderCreated extends OrderEvent {
  const OrderCreated(this.params);
  final CreateOrderParams params;

  @override
  List<Object> get props => [params];
}
