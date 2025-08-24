import 'package:get_it/get_it.dart';
import 'package:tourism_kg/core/base/base_di.dart';
import 'package:tourism_kg/features/payment/data/datasources/payment_remote_data_source.dart';
import 'package:tourism_kg/features/payment/data/repository/payment_repository_impl.dart';
import 'package:tourism_kg/features/payment/domain/repository/payment_repository.dart';
import 'package:tourism_kg/features/payment/domain/usecases/initiate_payment_usecase.dart';
import 'package:tourism_kg/features/payment/presentation/bloc/order_detail_bloc.dart';

class PaymentDi extends BaseDi {
  @override
  void setup(GetIt di) {
    di
      ..registerFactory(
        () =>
            OrderDetailBloc(getById: di(), delete: di(), initiatePayment: di()),
      )
      ..registerFactory(() => InitiatePaymentUseCase(di()))
      ..registerLazySingleton<PaymentRepository>(
        () => PaymentRepositoryImpl(remoteDataSource: di()),
      )
      ..registerLazySingleton<PaymentRemoteDataSource>(
        () => PaymentRemoteDataSourceImpl(dio: di()),
      );
  }
}
