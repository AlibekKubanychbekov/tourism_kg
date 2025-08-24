import 'package:tourism_kg/features/tours/domain/entities/tour_entity.dart';

class TourModel extends TourEntity {
  const TourModel({
    required super.name,
    required super.duration,
    required super.price,
    required super.imageUrl,
    required super.date,
    required super.likeStatus,
    required super.rating,
  });

  factory TourModel.fromJson(Map<String, dynamic> json) {
    return TourModel(
      name: json['name'] as String? ?? '',
      duration: json['duration'] as String? ?? '',
      price: json['price'] as String? ?? '',
      imageUrl: json['image'] as String? ?? '',
      date: DateTime.tryParse(json['date'] as String? ?? '') ?? DateTime.utc(6),
      likeStatus: _likeStatusFromString(json['like'] as String?),
      rating: (json['rating'] as num? ?? 0).toDouble(),
    );
  }
}

LikeStatus _likeStatusFromString(String? status) {
  switch (status) {
    case 'with like':
      return LikeStatus.liked;
    case 'not like':
      return LikeStatus.notLiked;
    default:
      return LikeStatus.unknown;
  }
}
