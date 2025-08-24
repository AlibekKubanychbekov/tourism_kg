part of 'order_detail_bloc.dart';

abstract class OrderDetailEvent extends Equatable {
  const OrderDetailEvent();

  @override
  List<Object> get props => [];
}

class OrderDetailFetched extends OrderDetailEvent {
  const OrderDetailFetched(this.id);
  final int id;

  @override
  List<Object> get props => [id];
}

class OrderDeleted extends OrderDetailEvent {
  const OrderDeleted(this.id);
  final int id;

  @override
  List<Object> get props => [id];
}

class PaymentInitiated extends OrderDetailEvent {
  const PaymentInitiated(this.orderId);
  final int orderId;

  @override
  List<Object> get props => [orderId];
}
