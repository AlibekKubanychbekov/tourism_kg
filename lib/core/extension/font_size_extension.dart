import 'package:flutter/material.dart';

extension FontSizeExtension on BuildContext {
  double font(num fontSize) =>
      MediaQuery.of(this).textScaler.scale(fontSize.toDouble());
}
