import 'package:tourism_kg/features/tour/domain/entities/tour_entity.dart';

class TourModel extends TourEntity {
  const TourModel({
    required super.id,
    required super.title,
    required super.description,
    required super.price,
    required super.place,
    super.image,
  });

  factory TourModel.fromJson(Map<String, dynamic> json) {
    return TourModel(
      id: json['id'] as int,
      title: json['title'] as String,
      description: json['description'] as String,
      price: json['price'] as int,
      place: json['place'] as String,
      image: json['image'] as String?,
    );
  }
}
