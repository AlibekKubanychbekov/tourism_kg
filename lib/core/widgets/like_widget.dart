import 'package:flutter/material.dart';
import 'package:tourism_kg/core/theme/base_colors.dart';

class LikeWidget extends StatelessWidget {
  LikeWidget({super.key});

  final isLiked = ValueNotifier<bool>(false);
  void toggleLike() {
    isLiked.value = !isLiked.value;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: toggleLike,
      child: ValueListenableBuilder(
        valueListenable: isLiked,
        builder: (context, value, child) {
          return AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            transitionBuilder: (child, animation) {
              return ScaleTransition(scale: animation, child: child);
            },
            child: isLiked.value
                ? Icon(
                    Icons.favorite,
                    key: const ValueKey<String?>(null),
                    color: ToursColors.color.likeColor.color(),
                    size: 24,
                  )
                : Icon(
                    Icons.favorite_border,
                    key: const ValueKey<String?>(null),
                    color: ToursColors.color.mainLight.color(),
                    size: 24,
                  ),
          );
        },
      ),
    );
  }
}
