import 'package:flutter/material.dart';

abstract class AppColors {
  static const mainDark = Color(0xff000000);
  static const ratingColor = Color(0xffE48C3F);
  static const greenColor = Color(0xff40D885);
  static const mainTextClr = Color(0xffFFFFFF);
  static const unSelectedClr = Color(0xffEDEDED);
  static const buttonColor = Color(0xff3DD0C9);
  static const likeColor = Color(0xffFF0000);
  static const greyColor = Color(0xffF7F8FA);
}

class $ColorData {
  const $ColorData();
  ColorData get mainDark => const ColorData(0xff000000);
  ColorData get ratingColor => const ColorData(0xffE48C3F);
  ColorData get greenColor => const ColorData(0xff40D885);
  ColorData get mainLight => const ColorData(0xffFFFFFF);
  ColorData get unSelectedClr => const ColorData(0xffEDEDED);
  ColorData get buttonColor => const ColorData(0xff3DD0C9);
  ColorData get likeColor => const ColorData(0xffFF0000);
  ColorData get greyColor => const ColorData(0xffF7F8FA);
  ColorData get shadowColor => const ColorData(0x00000000);
  List<ColorData> get allColors => [
    mainDark,
    ratingColor,
    greenColor,
    mainLight,
    unSelectedClr,
    buttonColor,
    likeColor,
    greyColor,
    shadowColor,
  ];
}

class ColorData {
  const ColorData(this._colorName);
  final int _colorName;
  Color color() {
    return Color(_colorName);
  }
}

class ToursColors {
  const ToursColors._();
  static $ColorData color = const $ColorData();
}
