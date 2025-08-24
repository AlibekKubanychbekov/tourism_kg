import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tourism_kg/core/enum/order_detail_status.dart';
import 'package:tourism_kg/features/order/domain/entities/order_entity.dart';
import 'package:tourism_kg/features/order/domain/usecases/delete_order_usecase.dart';
import 'package:tourism_kg/features/order/domain/usecases/get_order_by_id_usecase.dart';
import 'package:tourism_kg/features/payment/domain/usecases/initiate_payment_usecase.dart';

part 'order_detail_event.dart';
part 'order_detail_state.dart';

class OrderDetailBloc extends Bloc<OrderDetailEvent, OrderDetailState> {
  OrderDetailBloc({
    required GetOrderByIdUseCase getById,
    required DeleteOrderUseCase delete,
    required InitiatePaymentUseCase initiatePayment,
  }) : _getByIdUseCase = getById,
       _deleteUseCase = delete,
       _initiatePaymentUseCase = initiatePayment,
       super(const OrderDetailState()) {
    on<OrderDetailFetched>(_onFetched);
    on<OrderDeleted>(_onDeleted);
    on<PaymentInitiated>(_onPaymentInitiated);
  }

  final GetOrderByIdUseCase _getByIdUseCase;
  final InitiatePaymentUseCase _initiatePaymentUseCase;
  final DeleteOrderUseCase _deleteUseCase;

  Future<void> _onFetched(
    OrderDetailFetched event,
    Emitter<OrderDetailState> emit,
  ) async {
    emit(state.copyWith(status: OrderDetailStatus.loading));
    final result = await _getByIdUseCase(event.id);
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: OrderDetailStatus.failure,
          message: failure.message,
        ),
      ),
      (order) =>
          emit(state.copyWith(status: OrderDetailStatus.success, order: order)),
    );
  }

  Future<void> _onPaymentInitiated(
    PaymentInitiated event,
    Emitter<OrderDetailState> emit,
  ) async {
    emit(state.copyWith(status: OrderDetailStatus.paymentInProgress));
    final result = await _initiatePaymentUseCase(event.orderId);
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: OrderDetailStatus.failure,
          message: failure.message,
        ),
      ),
      (session) => emit(
        state.copyWith(
          status: OrderDetailStatus.success,
          paymentUrl: session.paymentUrl,
        ),
      ),
    );
  }

  Future<void> _onDeleted(
    OrderDeleted event,
    Emitter<OrderDetailState> emit,
  ) async {
    emit(state.copyWith(status: OrderDetailStatus.deleting));
    final result = await _deleteUseCase(event.id);
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: OrderDetailStatus.success,
          message: failure.message,
        ),
      ),
      (_) => emit(state.copyWith(status: OrderDetailStatus.deleted)),
    );
  }
}
