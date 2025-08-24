import 'package:flutter/material.dart';
import 'package:tourism_kg/core/extension/build_context_extension.dart';
import 'package:tourism_kg/core/gen/assets.gen.dart';
import 'package:tourism_kg/core/widgets/base_container.dart';

class MainImageBanner extends StatelessWidget {
  const MainImageBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseContainer(
      width: double.infinity,
      height: context.height * 0.205,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(15),
          bottomRight: Radius.circular(15),
        ),
        image: DecorationImage(
          image: Assets.images.burana.provider(),
          alignment: Alignment.topCenter,
          fit: BoxFit.fitWidth,
        ),
      ),
      // child: SizedBox.shrink(),
    );
  }
}
