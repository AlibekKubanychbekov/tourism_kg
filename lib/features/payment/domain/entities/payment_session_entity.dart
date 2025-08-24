import 'package:equatable/equatable.dart';

class PaymentSessionEntity extends Equatable {
  const PaymentSessionEntity({required this.paymentUrl});
  final String paymentUrl;

  @override
  List<Object?> get props => [paymentUrl];
}
