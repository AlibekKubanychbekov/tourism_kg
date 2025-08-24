import 'package:tourism_kg/features/payment/domain/entities/payment_session_entity.dart';

class PaymentSessionModel extends PaymentSessionEntity {
  const PaymentSessionModel({required super.paymentUrl});

  factory PaymentSessionModel.fromJson(Map<String, dynamic> json) {
    return PaymentSessionModel(
      paymentUrl: json['payment_url'] as String? ?? '',
    );
  }
}
