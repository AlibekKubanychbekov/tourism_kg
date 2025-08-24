import 'package:tourism_kg/features/order/domain/entities/order_entity.dart';

class OrderModel extends OrderEntity {
  const OrderModel({
    required super.id,
    required super.userId,
    required super.tourDateId,
    required super.quantity,
    required super.isPaid,
    required super.createdAt,
    required super.totalPrice,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'] as int,
      userId: json['user'] as int,
      tourDateId: json['tour_date'] as int,
      quantity: json['quantity'] as int,
      isPaid: json['paid'] as bool,
      createdAt: DateTime.parse(json['created'] as String),
      totalPrice: double.tryParse(json['total_price'].toString()) ?? 0.0,
    );
  }
}
