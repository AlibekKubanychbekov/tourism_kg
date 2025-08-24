import 'package:flutter/widgets.dart';

extension SpacingExtension on num {
  SizedBox get horizontalSpace => SizedBox(width: toDouble());

  SizedBox get verticalSpace => SizedBox(height: toDouble());
}

extension ResponsiveLayoutExtension on BuildContext {
  static const Size _designSize = Size(375, 861);

  MediaQueryData get _mediaQuery => MediaQuery.of(this);

  double get widthScr => _mediaQuery.size.width;

  double get heightScr => _mediaQuery.size.height;

  double get _widthScaleFactor => widthScr / _designSize.width;

  double get _heightScaleFactor => heightScr / _designSize.height;

  double w(num width) => width * _widthScaleFactor;

  double h(num height) => height * _heightScaleFactor;

  double sp(num fontSize) => fontSize * _widthScaleFactor;

  double r(num radius) =>
      radius *
      (_widthScaleFactor < _heightScaleFactor
          ? _widthScaleFactor
          : _heightScaleFactor);
}
