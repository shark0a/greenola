import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/Features/profileComplete/data/models/activity_models/acivity_items_model.dart';
import 'package:greenola/Features/profileComplete/presentation/manager/profile_complete_provider.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/activity_widgets/customize_used_container.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';
import 'package:greenola/app/widgets/customize_header_text.dart';

class CustomizeActivityGridView extends StatelessWidget {
  const CustomizeActivityGridView({super.key, required this.provider});

  final ProfileCompleteProvider provider;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        CustomizeHeaderText(title: 'How often do you go to the gym?'),
        SizedBox(height: 16.h),
        Wrap(
          spacing: 12.w,
          runSpacing: 14.h,
          children: List.generate(acivityGymOfenItemsList.length, (index) {
            return GestureDetector(
              onTap: () {
                provider.toggleHowOfenGoGymIndex(index);
              },
              child: SizedBox(
                width: (MediaQuery.of(context).size.width - 16 * 2 - 12.w) / 2,
                child: CustomizeUsedContainer(
                  containerBg: index == provider.activityHowOfenGoGymIndex
                      ? AppStyles.Used_Buttons_Disabled
                      : null,
                  imageUrl: acivityGymOfenItemsList[index].imageUrl,
                  title: acivityGymOfenItemsList[index].title,
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}
