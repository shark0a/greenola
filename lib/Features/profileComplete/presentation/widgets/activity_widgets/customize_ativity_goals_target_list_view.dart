import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/Features/profileComplete/data/models/activity_models/acivity_items_model.dart';
import 'package:greenola/Features/profileComplete/presentation/manager/profile_complete_provider.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/activity_widgets/customize_used_container.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';
import 'package:greenola/app/widgets/customize_header_text.dart';

class CustomizeAtivityGoalsTargetListView extends StatelessWidget {
  const CustomizeAtivityGoalsTargetListView({
    super.key,
    required this.provider,
  });

  final ProfileCompleteProvider provider;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        CustomizeHeaderText(title: 'What\'s your goal?'),
        SizedBox(height: 16.h),
        Row(
          children: List.generate(
            acivityGoalsItemsList.length,
            (index) => Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  right: index != acivityGoalsItemsList.length - 1 ? 12 : 0,
                ),
                child: GestureDetector(
                  onTap: () {
                    provider.toggleActivityGoalsIndex(index);
                  },
                  child: CustomizeUsedContainer(
                    containerBg: index == provider.activityGoalsIndex
                        ? AppStyles.Used_Buttons_Disabled
                        : null,
                    row: false,
                    imageUrl: acivityGoalsItemsList[index].imageUrl,
                    title: acivityGoalsItemsList[index].title,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
