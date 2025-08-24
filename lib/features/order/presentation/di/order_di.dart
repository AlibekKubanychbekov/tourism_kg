import 'package:get_it/get_it.dart';
import 'package:tourism_kg/core/base/base_di.dart';
import 'package:tourism_kg/features/order/data/datasources/order_remote_data_source.dart';
import 'package:tourism_kg/features/order/data/datasources/order_remote_data_source_impl.dart';
import 'package:tourism_kg/features/order/data/repository/order_repository_impl.dart';
import 'package:tourism_kg/features/order/domain/repository/order_repository.dart';
import 'package:tourism_kg/features/order/domain/usecases/create_order_usecase.dart';
import 'package:tourism_kg/features/order/domain/usecases/delete_order_usecase.dart';
import 'package:tourism_kg/features/order/domain/usecases/get_order_by_id_usecase.dart';
import 'package:tourism_kg/features/order/domain/usecases/get_orders_usecase.dart';
import 'package:tourism_kg/features/order/domain/usecases/update_order_usecase.dart';
import 'package:tourism_kg/features/order/presentation/bloc/order_bloc.dart';

class OrderDi extends BaseDi {
  @override
  void setup(GetIt di) {
    di
      ..registerFactory(
        () => OrderBloc(getOrdersUseCase: di(), createOrderUseCase: di()),
      )
      ..registerFactory(() => GetOrderByIdUseCase(di()))
      ..registerFactory(() => GetOrdersUseCase(di()))
      ..registerFactory(() => CreateOrderUseCase(di()))
      ..registerFactory(() => UpdateOrderUseCase(di()))
      ..registerFactory(() => DeleteOrderUseCase(di()))
      ..registerLazySingleton<OrderRepository>(
        () => OrderRepositoryImpl(remoteDataSource: di()),
      )
      ..registerLazySingleton<OrderRemoteDataSource>(
        () => OrderRemoteDataSourceImpl(dio: di()),
      );
  }
}
