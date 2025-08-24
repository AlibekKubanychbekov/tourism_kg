import 'package:flutter/material.dart';
import 'package:tourism_kg/core/extension/responsive_layout_extension.dart';
import 'package:tourism_kg/core/gen/assets.gen.dart';

class SwitchLanguage extends StatefulWidget {
  const SwitchLanguage({super.key});

  @override
  State<SwitchLanguage> createState() => _SwitchLanguageState();
}

class _SwitchLanguageState extends State<SwitchLanguage> {
  final localButton = ValueNotifier<String?>(Assets.icons.rusIcon.path);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: localButton,
      builder: (context, value, child) {
        return Row(
          children: [
            switchContainer(
              value: localButton.value == Assets.icons.rusIcon.path,
              onChanged: (value) {
                if (localButton.value != Assets.icons.rusIcon.path) {
                  localButton.value = Assets.icons.rusIcon.path;
                } else {
                  localButton.value = Assets.icons.rusIcon.path;
                }
              },
              image: localButton.value == Assets.icons.rusIcon.path
                  ? Assets.icons.rusIcon.path
                  : Assets.icons.transparent.path,
            ),
            2.horizontalSpace,
            switchContainer(
              value: localButton.value == Assets.icons.engIcon.path,
              onChanged: (value) {
                if (localButton.value != Assets.icons.engIcon.path) {
                  localButton.value = Assets.icons.engIcon.path;
                } else {
                  localButton.value = Assets.icons.engIcon.path;
                }
              },
              image: localButton.value == Assets.icons.engIcon.path
                  ? Assets.icons.engIcon.path
                  : Assets.icons.transparent.path,
            ),
            2.horizontalSpace,
            switchContainer(
              value: localButton.value == Assets.icons.kgzIcon.path,
              onChanged: (value) {
                if (localButton.value != Assets.icons.kgzIcon.path) {
                  localButton.value = Assets.icons.kgzIcon.path;
                } else {
                  localButton.value = Assets.icons.kgzIcon.path;
                }
              },
              image: localButton.value == Assets.icons.kgzIcon.path
                  ? Assets.icons.kgzIcon.path
                  : Assets.icons.transparent.path,
            ),
          ],
        );
      },
    );
  }
}

Widget switchContainer({
  required bool value,
  required ValueChanged<bool?> onChanged,
  required String image,
}) {
  return GestureDetector(
    onTap: () {
      onChanged(!value);
    },
    child: Container(
      width: 23.12,
      height: 16.77,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
      ),
      child: Padding(
        padding: const EdgeInsets.all(2.8),
        child: Image.asset(image, fit: BoxFit.fitWidth),
      ),
    ),
  );
}
