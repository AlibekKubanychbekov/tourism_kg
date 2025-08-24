import 'package:flutter/material.dart';

extension LayoutExtension on BuildContext {
  MediaQueryData get _mediaQuery => MediaQuery.of(this);

  double get screenWidth => _mediaQuery.size.width;

  double get screenHeight => _mediaQuery.size.height;

  double get keyboardPadding => _mediaQuery.viewInsets.bottom;

  double padHoriz(double percent) => screenWidth * percent;

  double padVertic(double percent) => screenHeight * percent;
}

extension PaddingExtension on BuildContext {
  EdgeInsets symPadding({double h = 0.0, double v = 0.0}) {
    return EdgeInsets.symmetric(
      horizontal: padHoriz(h),
      vertical: padVertic(v),
    );
  }

  EdgeInsets onlyPadding({
    double l = 0.0,
    double r = 0.0,
    double t = 0.0,
    double b = 0.0,
  }) {
    return EdgeInsets.only(
      left: padHoriz(l),
      right: padHoriz(r),
      top: padVertic(t),
      bottom: padVertic(b),
    );
  }
}
