import 'package:flutter/material.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';
import 'package:greenola/app/widgets/build_mini_circle.dart';

class CustomizeMacrosWidget extends StatelessWidget {
  const CustomizeMacrosWidget({
    super.key,
    required this.proteinPresentage,
    required this.carbPresentage,
    required this.fatPresentage,
  });

  final int proteinPresentage;
  final int carbPresentage;
  final int fatPresentage;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        buildMiniCircle(
          title: 'Protein',
          bg: Color(0x19EDB02C),
          progress: AppStyles.Used_Brand_colors_Protein,
          value: proteinPresentage / 100,

          label: '$proteinPresentage%',
        ),
        buildMiniCircle(
          label: '$carbPresentage%',
          bg: Color(0x1917765D),
          progress: AppStyles.Used_Brand_colors_Carb,
          value: carbPresentage / 100,
          title: 'Carbs',
        ),
        buildMiniCircle(
          label: '$fatPresentage%',
          bg: Color(0x19009A44),
          progress: AppStyles.Used_Brand_colors_Fat,
          value: fatPresentage / 100,
          title: 'Fats',
        ),
      ],
    );
  }
}
