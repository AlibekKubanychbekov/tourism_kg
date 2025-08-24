import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tourism_kg/core/provider/theme_provider.dart';
import 'package:tourism_kg/core/theme/base_colors.dart';

extension ThemeModeExtension on BuildContext {
  bool get isDark => Provider.of<ThemeProvider>(this).isDark;
  Color get primaryColor => isDark
      ? ToursColors.color.unSelectedClr.color()
      : ToursColors.color.mainDark.color();
  Color get secondaryColor => isDark
      ? ToursColors.color.mainDark.color()
      : ToursColors.color.unSelectedClr.color();
}
