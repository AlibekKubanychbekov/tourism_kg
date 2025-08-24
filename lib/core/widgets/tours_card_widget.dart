import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:tourism_kg/core/extension/build_context_extension.dart';
import 'package:tourism_kg/core/extension/padding_extension.dart';
import 'package:tourism_kg/core/extension/responsive_layout_extension.dart';
import 'package:tourism_kg/core/theme/base_colors.dart';
import 'package:tourism_kg/core/theme/theme_mode_extension.dart';
import 'package:tourism_kg/core/widgets/like_widget.dart';
import 'package:tourism_kg/features/tours/domain/entities/tour_entity.dart';

class ToursCardWidget extends StatelessWidget {
  const ToursCardWidget({required this.tour, required this.onTap, super.key});
  final TourEntity tour;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final fontSize = TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: context.primaryColor,
    );
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: CachedNetworkImage(
                  progressIndicatorBuilder: (context, url, progress) =>
                      SizedBox(
                        child: Shimmer.fromColors(
                          baseColor: context.primaryColor,
                          highlightColor: ToursColors.color.greenColor.color(),
                          child: Container(color: context.primaryColor),
                        ),
                      ),
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                  imageUrl: tour.imageUrl,
                  height: context.height * 0.386,
                  width: context.width / 1.2,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(top: 14, left: 12, child: LikeWidget()),
            ],
          ),
          7.verticalSpace,
          Padding(
            padding: context.symPadding(h: 0.1),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        tour.name,
                        style: fontSize.copyWith(
                          fontSize: context.sp(18),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        Text(tour.rating.toString(), style: fontSize),
                        Icon(
                          Icons.star,
                          color: ToursColors.color.ratingColor.color(),
                          size: context.width * 0.045,
                        ),
                      ],
                    ),
                  ],
                ),
                8.verticalSpace,
                Text(tour.duration, style: fontSize),
                8.verticalSpace,
                Text(tour.price, style: fontSize),
                8.verticalSpace,
                Text('Даты выездов: ${tour.date}', style: fontSize),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
