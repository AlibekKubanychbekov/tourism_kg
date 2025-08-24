import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:tourism_kg/core/extension/build_context_extension.dart';
import 'package:tourism_kg/core/extension/font_size_extension.dart';
import 'package:tourism_kg/core/extension/padding_extension.dart';
import 'package:tourism_kg/core/extension/responsive_layout_extension.dart';
import 'package:tourism_kg/core/theme/base_colors.dart';
import 'package:tourism_kg/core/theme/theme_mode_extension.dart';
import 'package:tourism_kg/core/widgets/like_widget.dart';
import 'package:tourism_kg/features/tours/domain/entities/tour_entity.dart';

class TourDetailsScreen extends StatelessWidget {
  const TourDetailsScreen({required this.subject, super.key});
  final TourEntity subject;

  @override
  Widget build(BuildContext context) {
    const fontSize = TextStyle(fontSize: 16, fontWeight: FontWeight.w500);
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Row(
          children: [
            Text(
              'Туры',
              textAlign: TextAlign.left,
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ],
        ),
        leading: GestureDetector(
          child: const Icon(Icons.arrow_back_ios),
          onTap: () => Navigator.of(context).pop(),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          24.verticalSpace,
          Center(
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: CachedNetworkImage(
                    height: context.height * 0.386,
                    width: context.width / 1.2,
                    imageUrl: subject.imageUrl,
                    fit: BoxFit.cover,
                    placeholder: (context, url) =>
                        const Center(child: CircularProgressIndicator()),
                    errorWidget: (context, url, error) =>
                        const Icon(Icons.error),
                    fadeInDuration: const Duration(milliseconds: 2000),
                  ),
                ),
                Positioned(top: 14, left: 12, child: LikeWidget()),
              ],
            ),
          ),
          7.verticalSpace,
          Padding(
            padding: context.onlyPadding(l: 0.0893, r: 0.0893),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        subject.name,
                        style: TextStyle(
                          fontSize: context.font(18),
                          fontWeight: FontWeight.w600,
                          color: context.primaryColor,
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        Text(subject.rating.toString(), style: fontSize),
                        Icon(
                          Icons.star,
                          color: ToursColors.color.ratingColor.color(),
                          size: context.width * 0.05,
                        ),
                      ],
                    ),
                  ],
                ),
                5.verticalSpace,
                Text(subject.duration, style: fontSize),
                5.verticalSpace,
                Text(subject.price, style: fontSize),
                5.verticalSpace,
                Text(
                  DateFormat('dd MMMM yyyy - ${'EEEE'}').format(subject.date),
                  style: fontSize,
                ),
                5.verticalSpace,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
