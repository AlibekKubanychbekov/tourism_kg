import 'package:fpdart/fpdart.dart';
import 'package:tourism_kg/core/error/failure.dart';
import 'package:tourism_kg/features/payment/domain/entities/payment_session_entity.dart';

abstract class PaymentRepository {
  Future<Either<Failure, PaymentSessionEntity>> initiatePayment({
    required int orderId,
  });
}
