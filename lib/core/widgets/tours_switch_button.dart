import 'package:flutter/material.dart';
import 'package:tourism_kg/core/extension/build_context_extension.dart';
import 'package:tourism_kg/core/extension/font_size_extension.dart';
import 'package:tourism_kg/core/theme/base_colors.dart';
import 'package:tourism_kg/core/theme/theme_mode_extension.dart';

class ToursSwitchButton extends StatelessWidget {
  const ToursSwitchButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isSwitched = ValueNotifier<bool>(false);
    return GestureDetector(
      onTap: () {
        isSwitched.value = !isSwitched.value;
      },
      child: ValueListenableBuilder(
        valueListenable: isSwitched,
        builder: (context, value, child) {
          return Row(
            children: [
              Container(
                height: context.height * 0.043,
                width: context.width * 0.4,
                decoration: BoxDecoration(
                  color: !isSwitched.value
                      ? ToursColors.color.greenColor.color()
                      : context.secondaryColor.withValues(alpha: 0.8),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(11.49),
                    bottomLeft: Radius.circular(11.49),
                  ),
                ),
                child: Center(
                  child: Text(
                    'Лучшие туры',
                    style: TextStyle(
                      fontSize: context.font(12),
                      fontWeight: FontWeight.w300,
                      color: context.primaryColor,
                    ),
                  ),
                ),
              ),
              Container(
                height: context.height * 0.043,
                width: context.width * 0.4,
                decoration: BoxDecoration(
                  color: isSwitched.value
                      ? ToursColors.color.greenColor.color()
                      : context.secondaryColor.withValues(alpha: 0.8),
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(11.49),
                    bottomRight: Radius.circular(11.49),
                  ),
                ),
                child: Center(
                  child: Text(
                    'Однодневные туры',
                    style: TextStyle(
                      fontSize: context.font(14),
                      fontWeight: FontWeight.w300,
                      color: context.primaryColor,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
