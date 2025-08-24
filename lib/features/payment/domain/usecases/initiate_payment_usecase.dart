import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/base/base_usecase.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/features/payment/domain/entities/payment_session_entity.dart';
import 'package:tourism_kg/features/payment/domain/repository/payment_repository.dart';

class InitiatePaymentUseCase implements BaseUseCase<PaymentSessionEntity, int> {
  InitiatePaymentUseCase(this.repository);
  final PaymentRepository repository;

  @override
  Future<Either<Failure, PaymentSessionEntity>> call(int orderId) {
    return repository.initiatePayment(orderId: orderId);
  }
}
