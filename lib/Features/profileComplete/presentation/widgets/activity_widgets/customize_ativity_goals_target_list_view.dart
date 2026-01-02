import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/Features/profileComplete/data/models/activity_models/acivity_items_model.dart';
import 'package:greenola/Features/profileComplete/presentation/manager/profile_complete_provider.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/activity_widgets/customize_used_container.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';
import 'package:greenola/app/widgets/customize_header_text.dart';
import 'package:provider/provider.dart';

class CustomizeAtivityGoalsTargetListView extends StatelessWidget {
  const CustomizeAtivityGoalsTargetListView({super.key});

  @override
  Widget build(BuildContext context) {
    log("only goools rebuild ");
    return Column(
      crossAxisAlignment: .start,
      children: [
        CustomizeHeaderText(title: 'What\'s your goal?'),
        SizedBox(height: 16.h),
        Consumer<ProfileCompleteProvider>(
          builder: (context, value, child) => Row(
            children: List.generate(
              acivityGoalsItemsList.length,
              (index) => Expanded(
                child: Padding(
                  padding: EdgeInsetsDirectional.only(end: 12.w),
                  child: GestureDetector(
                    onTap: () {
                      value.toggleActivityGoalsIndex(index);
                    },
                    child: CustomizeUsedContainer(
                      containerBg: index == value.activityGoalsIndex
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
        ),
      ],
    );
  }
}
