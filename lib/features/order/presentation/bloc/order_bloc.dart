import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tourism_kg/core/base/base_usecase.dart';
import 'package:tourism_kg/features/order/domain/entities/order_entity.dart';
import 'package:tourism_kg/features/order/domain/usecases/create_order_usecase.dart';
import 'package:tourism_kg/features/order/domain/usecases/get_orders_usecase.dart';

part 'order_event.dart';
part 'order_state.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  OrderBloc({
    required GetOrdersUseCase getOrdersUseCase,
    required CreateOrderUseCase createOrderUseCase,
  }) : _getOrdersUseCase = getOrdersUseCase,
       _createOrderUseCase = createOrderUseCase,
       super(const OrderState()) {
    on<OrdersFetched>(_onOrdersFetched);
    on<OrderCreated>(_onOrderCreated);
  }

  final GetOrdersUseCase _getOrdersUseCase;
  final CreateOrderUseCase _createOrderUseCase;

  Future<void> _onOrdersFetched(
    OrdersFetched event,
    Emitter<OrderState> emit,
  ) async {
    emit(state.copyWith(status: OrderStatus.loading));
    final result = await _getOrdersUseCase(NoParams());
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: OrderStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (orders) =>
          emit(state.copyWith(status: OrderStatus.success, orders: orders)),
    );
  }

  Future<void> _onOrderCreated(
    OrderCreated event,
    Emitter<OrderState> emit,
  ) async {
    emit(state.copyWith(createStatus: CreateOrderStatus.creating));
    final result = await _createOrderUseCase(event.params);
    result.fold(
      (failure) => emit(
        state.copyWith(
          createStatus: CreateOrderStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (_) {
        emit(state.copyWith(createStatus: CreateOrderStatus.success));
        add(OrdersFetched());
      },
    );
  }
}
