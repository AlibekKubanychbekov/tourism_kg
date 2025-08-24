import 'package:dio/dio.dart';
import 'package:tourism_kg/features/payment/data/models/payment_session_model.dart';

abstract class PaymentRemoteDataSource {
  Future<PaymentSessionModel> initiatePayment({required int orderId});
}

class PaymentRemoteDataSourceImpl implements PaymentRemoteDataSource {
  PaymentRemoteDataSourceImpl({required this.dio});
  final Dio dio;

  @override
  Future<PaymentSessionModel> initiatePayment({required int orderId}) async {
    final response = await dio.post<Map<String, dynamic>>(
      '/payment/$orderId/pay/',
    );
    return PaymentSessionModel.fromJson(response.data!);
  }
}
