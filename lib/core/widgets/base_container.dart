import 'package:flutter/material.dart';

class BaseContainer extends StatelessWidget {
  const BaseContainer({
    super.key,
    this.width,
    this.margin,
    this.child,
    this.height,
    this.padding,
    this.decoration,
    this.color,
    this.borderRadius,
    this.borderColor,
    this.border,
    this.image,
  });

  final double? width;
  final double? height;
  final EdgeInsets? margin;
  final EdgeInsets? padding;
  final BoxDecoration? decoration;
  final ImageProvider<Object>? image;
  final Color? color;
  final BorderRadius? borderRadius;
  final Color? borderColor;
  final Border? border;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: padding,
      margin: margin,
      decoration: decoration?.copyWith(
        image: image != null ? DecorationImage(image: image!) : null,
        border: border,
        borderRadius: borderRadius,
        color: color ?? Colors.transparent,
      ),
      child: child,
    );
  }
}
