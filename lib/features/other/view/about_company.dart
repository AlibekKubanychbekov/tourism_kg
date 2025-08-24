import 'package:flutter/material.dart';
import 'package:tourism_kg/core/extension/padding_extension.dart';
import 'package:tourism_kg/core/gen/assets.gen.dart';
import 'package:tourism_kg/core/theme/theme_mode_extension.dart';
import 'package:tourism_kg/core/utils/base_elevated_button.dart';
import 'package:tourism_kg/core/widgets/base_container.dart';

class AboutCompany extends StatelessWidget {
  const AboutCompany({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Assets.images.logoTourism.image(scale: 2.8),
          ),
          SliverList.builder(
            itemBuilder: (context, index) {
              final title = categoryDataTours[index];
              return BaseContainer(
                margin: context.symPadding(h: 0.15).copyWith(top: 24),
                child: BaseElevatedButton(
                  backgroundColor: context.secondaryColor.withValues(
                    alpha: 0.9,
                  ),
                  text: title,
                  onPressed: () {
                    switch (index) {
                      case 0:
                        break;
                      case 1:
                        break;
                      case 2:
                        break;
                      default:
                        const SizedBox.shrink();
                    }
                  },
                ),
              );
            },
            itemCount: categoryDataTours.length,
          ),
        ],
      ),
    );
  }

  List<String> get categoryDataTours {
    return <String>[
      'fb.: alibek_kubanychbekov',
      'inst.: alibek_kubanychbekov',
      'phone: +996 999 700 188',
      'Контакты',
      'Гиды',
    ];
  }
}
