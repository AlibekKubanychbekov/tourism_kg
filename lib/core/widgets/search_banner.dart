import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tourism_kg/core/extension/build_context_extension.dart';
import 'package:tourism_kg/core/extension/padding_extension.dart';
import 'package:tourism_kg/core/extension/responsive_layout_extension.dart';
import 'package:tourism_kg/core/gen/assets.gen.dart';
import 'package:tourism_kg/core/provider/theme_provider.dart';
import 'package:tourism_kg/core/theme/theme_mode_extension.dart';
import 'package:tourism_kg/core/widgets/base_container.dart';
import 'package:tourism_kg/core/widgets/switch_language.dart';

class SearchBanner extends StatelessWidget {
  const SearchBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseContainer(
      height: context.height * 0.044,
      width: double.infinity,
      padding: context.symPadding(h: 0.0175),
      color: context.secondaryColor.withValues(alpha: 0.9),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(context.height * 0.018),
          bottomRight: Radius.circular(context.height * 0.018),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            height: context.height * 0.105,
            width: context.width * 0.12,
            child: GestureDetector(
              onTap: () {
                Provider.of<ThemeProvider>(
                  context,
                  listen: false,
                ).toggleTheme();
              },
              child: Assets.images.logoTourism.image(),
            ),
          ),
          24.horizontalSpace,
          Container(
            width: context.width * 0.190,
            height: context.height * 0.022,
            decoration: BoxDecoration(
              color: context.secondaryColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: context.primaryColor.withValues(alpha: 0.3),
              ),
            ),
            child: const SwitchLanguage(),
          ),
        ],
      ),
    );
  }
}
