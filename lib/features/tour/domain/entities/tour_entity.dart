import 'package:equatable/equatable.dart';

class TourEntity extends Equatable {
  const TourEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.place,
    this.image,
  });
  final int id;
  final String title;
  final String description;
  final int price;
  final String place;
  final String? image;

  @override
  List<Object?> get props => [id, title, description, price, place, image];
}
