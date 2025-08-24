import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tourism_kg/core/extension/padding_extension.dart';
import 'package:tourism_kg/core/extension/responsive_layout_extension.dart';
import 'package:tourism_kg/core/theme/theme_mode_extension.dart';
import 'package:tourism_kg/core/utils/base_elevated_button.dart';
import 'package:tourism_kg/core/widgets/base_container.dart';
import 'package:tourism_kg/features/other/view/about_company.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: 140.verticalSpace),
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
                        Navigator.of(context).push(
                          CupertinoPageRoute<WidgetBuilder>(
                            builder: (_) => const AboutCompany(),
                          ),
                        );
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
    return <String>['О компании', 'Туры', 'Избранные туры', 'Контакты', 'Гиды'];
  }
}
