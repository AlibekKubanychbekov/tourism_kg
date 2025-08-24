import 'package:flutter/material.dart';
import 'package:tourism_kg/core/extension/build_context_extension.dart';
import 'package:tourism_kg/core/extension/font_size_extension.dart';
import 'package:tourism_kg/core/theme/base_colors.dart';
import 'package:tourism_kg/core/theme/theme_mode_extension.dart';

class MainBottomNaviItem extends StatelessWidget {
  const MainBottomNaviItem({
    required this.onTap,
    required this.icon,
    required this.isActive,
    required this.label,
    super.key,
  });
  final String label;
  final bool isActive;
  final String icon;
  final void Function() onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          SizedBox(
            height: context.height * 0.067,
            child: Image.asset(
              icon,
              color: isActive
                  ? ToursColors.color.greenColor.color()
                  : context.primaryColor,
              scale: isActive ? 2 : 2.6,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: context.font(8),
              fontWeight: FontWeight.w600,
              color: isActive
                  ? ToursColors.color.greenColor.color()
                  : context.primaryColor,
            ),
          ),
        ],
      ),
    );
  }
}
