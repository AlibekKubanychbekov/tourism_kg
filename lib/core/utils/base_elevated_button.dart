import 'package:flutter/material.dart';
import 'package:tourism_kg/core/theme/base_colors.dart';
import 'package:tourism_kg/core/theme/theme_mode_extension.dart';

class BaseElevatedButton extends StatelessWidget {
  const BaseElevatedButton({
    super.key,
    required this.onPressed,
    this.text,
    this.child,
    this.isLoading = false,
    this.style,
    this.backgroundColor,
  }) : assert(
         text == null || child == null,
         'Нельзя одновременно передавать text и child',
       );

  final VoidCallback? onPressed;
  final String? text;
  final Widget? child;
  final Color? backgroundColor;
  final bool isLoading;
  final ButtonStyle? style;

  @override
  Widget build(BuildContext context) {
    final defaultStyle = ElevatedButton.styleFrom(
      backgroundColor: backgroundColor ?? AppColors.buttonColor,
      foregroundColor: context.primaryColor,
      disabledBackgroundColor: AppColors.buttonColor.withValues(alpha: 0.5),

      minimumSize: const Size.fromHeight(49),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    );
    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: defaultStyle.merge(style),
      child: isLoading
          ? const SizedBox(
              height: 24,
              width: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: AppColors.mainDark,
              ),
            )
          : child ?? Text(text ?? ''),
    );
  }
}
