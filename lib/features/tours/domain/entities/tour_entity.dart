import 'package:equatable/equatable.dart';

enum LikeStatus { liked, notLiked, unknown }

class TourEntity extends Equatable {
  const TourEntity({
    required this.name,
    required this.duration,
    required this.price,
    required this.imageUrl,
    required this.date,
    required this.likeStatus,
    required this.rating,
  });

  final String name;
  final String duration;
  final String price;
  final String imageUrl;
  final DateTime date;
  final LikeStatus likeStatus;
  final double rating;

  @override
  List<Object?> get props => [
    name,
    duration,
    price,
    imageUrl,
    date,
    likeStatus,
    rating,
  ];
}
