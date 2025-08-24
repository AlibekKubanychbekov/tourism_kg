import 'package:flutter/material.dart';
import 'package:tourism_kg/core/extension/build_context_extension.dart';
import 'package:tourism_kg/core/extension/padding_extension.dart';
import 'package:tourism_kg/core/gen/assets.gen.dart';
import 'package:tourism_kg/core/widgets/main_bottom_navi_item.dart';

class MainBottomNavigation extends StatelessWidget {
  const MainBottomNavigation({
    required this.activeIndex,
    required this.onTap,
    super.key,
  });

  final int activeIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: context.height * 0.0806,
      padding: context.symPadding(h: 0.05),
      decoration: const BoxDecoration(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          MainBottomNaviItem(
            onTap: () => onTap(0),
            icon: Assets.icons.iconHome.path,
            isActive: activeIndex == 0,
            label: 'Главная',
          ),
          MainBottomNaviItem(
            onTap: () => onTap(1),
            icon: Assets.icons.iconCategory.path,
            isActive: activeIndex == 1,
            label: 'Категории',
          ),
          MainBottomNaviItem(
            onTap: () => onTap(2),
            icon: Assets.images.logoTourism.path,
            isActive: activeIndex == 2,
            label: '',
          ),
          MainBottomNaviItem(
            onTap: () => onTap(3),
            icon: Assets.icons.iconMessage.path,
            isActive: activeIndex == 3,
            label: 'Чат',
          ),
          MainBottomNaviItem(
            onTap: () => onTap(4),
            icon: Assets.icons.iconProfile.path,
            isActive: activeIndex == 4,
            label: 'Профиль',
          ),
        ],
      ),
    );
  }
}
