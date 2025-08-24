import 'package:flutter/material.dart';
import 'package:tourism_kg/core/theme/theme_mode_extension.dart';

class AuthCardContainer extends StatelessWidget {
  const AuthCardContainer({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      constraints: const BoxConstraints(maxWidth: 400),
      decoration: BoxDecoration(
        color: context.secondaryColor.withValues(alpha: 1.2),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: child,
    );
  }
}
