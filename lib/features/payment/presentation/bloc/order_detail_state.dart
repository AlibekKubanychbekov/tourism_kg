part of 'order_detail_bloc.dart';

class OrderDetailState extends Equatable {
  const OrderDetailState({
    this.status = OrderDetailStatus.initial,
    this.order,
    this.message,
    this.paymentUrl,
  });

  final OrderDetailStatus status;
  final OrderEntity? order;
  final String? message;
  final String? paymentUrl;

  OrderDetailState copyWith({
    OrderDetailStatus? status,
    OrderEntity? order,
    String? message,
    String? paymentUrl,
  }) {
    return OrderDetailState(
      status: status ?? this.status,
      order: order ?? this.order,
      message: message ?? this.message,
      paymentUrl: paymentUrl ?? this.paymentUrl,
    );
  }

  @override
  List<Object?> get props => [status, order, message, paymentUrl];
}
