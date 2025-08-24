import 'package:flutter/material.dart';
import 'package:tourism_kg/core/extension/padding_extension.dart';
import 'package:tourism_kg/core/theme/base_colors.dart'; // Ваши цвета
import 'package:tourism_kg/core/theme/theme_mode_extension.dart'; // Ваши расширения

void showAppToast(
  BuildContext context, {
  required String message,
  Color? backgroundColor,
  bool isError = false,
}) {
  ScaffoldMessenger.of(context).hideCurrentSnackBar();
  final color = isError
      ? ToursColors.color.likeColor.color()
      : context.primaryColor.withValues(alpha: 0.9);
  final snackBar = SnackBar(
    backgroundColor: Colors.transparent,
    elevation: 0,
    content: Container(
      padding: context.symPadding(h: 24, v: 16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        message,
        style: TextStyle(color: context.primaryColor, fontSize: 16),
        textAlign: TextAlign.center,
      ),
    ),
  );

  ScaffoldMessenger.of(context).showSnackBar(snackBar);
}
