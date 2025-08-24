import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tourism_kg/core/extension/padding_extension.dart';
import 'package:tourism_kg/core/theme/theme_mode_extension.dart';

class BaseTextField extends StatelessWidget {
  const BaseTextField({
    super.key,
    required this.controller,
    this.hintText,
    this.errorText,
    this.onChanged,
    this.validator,
    this.keyboardType,
    this.obscureText = false,
    this.readOnly = false,
    this.maxLines = 1,
    this.suffixIcon,
    this.prefixIcon,
    this.inputFormatters,
    this.textAlign = TextAlign.start,
  });

  final TextEditingController controller;
  final String? hintText;
  final String? errorText;
  final void Function(String)? onChanged;
  final FormFieldValidator<String>? validator;
  final TextInputType? keyboardType;
  final bool obscureText;
  final bool readOnly;
  final int? maxLines;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final List<TextInputFormatter>? inputFormatters;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none, // Убираем рамку по умолчанию
    );

    return TextFormField(
      controller: controller,
      onChanged: onChanged,
      validator: validator,
      keyboardType: keyboardType,
      obscureText: obscureText,
      readOnly: readOnly,
      maxLines: maxLines,
      inputFormatters: inputFormatters,
      textAlign: textAlign,
      style: TextStyle(color: context.primaryColor),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(
          color: context.primaryColor.withValues(alpha: 0.5),
        ),
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
        filled: true,
        fillColor: context.secondaryColor.withValues(alpha: 0.8),
        border: border,
        enabledBorder: border,
        focusedBorder: border,
        errorBorder: border.copyWith(
          borderSide: BorderSide(
            color: context.primaryColor.withValues(alpha: 0.1),
            width: 2,
          ),
        ),
        isDense: true,
        contentPadding: context.symPadding(h: 0.043, v: 0.015),
      ),
    );
  }
}
