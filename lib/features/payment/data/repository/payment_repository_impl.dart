import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/core/mixin/repository_error_handler.dart';
import 'package:tourism_kg/features/payment/data/datasources/payment_remote_data_source.dart';
import 'package:tourism_kg/features/payment/domain/entities/payment_session_entity.dart';
import 'package:tourism_kg/features/payment/domain/repository/payment_repository.dart';

class PaymentRepositoryImpl
    with RepositoryErrorHandler
    implements PaymentRepository {
  PaymentRepositoryImpl({required this.remoteDataSource});
  final PaymentRemoteDataSource remoteDataSource;

  @override
  Future<Either<Failure, PaymentSessionEntity>> initiatePayment({
    required int orderId,
  }) async {
    return handleRequest<PaymentSessionEntity>(
      () => remoteDataSource.initiatePayment(orderId: orderId),
    );
  }
}
