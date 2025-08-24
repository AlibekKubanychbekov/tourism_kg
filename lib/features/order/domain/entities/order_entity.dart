import 'package:equatable/equatable.dart';

class OrderEntity extends Equatable {
  const OrderEntity({
    required this.id,
    required this.userId,
    required this.tourDateId,
    required this.quantity,
    required this.isPaid,
    required this.createdAt,
    required this.totalPrice,
  });

  final int id;
  final int userId;
  final int tourDateId;
  final int quantity;
  final bool isPaid;
  final DateTime createdAt;
  final double totalPrice;

  @override
  List<Object?> get props => [
    id,
    userId,
    tourDateId,
    quantity,
    isPaid,
    createdAt,
    totalPrice,
  ];
}
