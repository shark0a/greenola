import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/Features/profileComplete/data/models/activity_models/acivity_items_model.dart';
import 'package:greenola/Features/profileComplete/presentation/manager/profile_complete_provider.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/activity_widgets/customize_used_container.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';
import 'package:greenola/app/widgets/customize_header_text.dart';
import 'package:provider/provider.dart';

class CustomizeActivityGridView extends StatelessWidget {
  const CustomizeActivityGridView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomizeHeaderText(title: 'How often do you go to the gym?'),
        SizedBox(height: 16.h),

        Consumer<ProfileCompleteProvider>(
          builder: (context, provider, child) {
            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12.w,
                mainAxisSpacing: 14.h,
                mainAxisExtent: 56.h,
              ),
              itemCount: acivityGymOfenItemsList.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    provider.toggleHowOfenGoGymIndex(index);
                  },
                  child: CustomizeUsedContainer(
                    containerBg: index == provider.activityHowOfenGoGymIndex
                        ? AppStyles.Used_Buttons_Disabled
                        : null,
                    imageUrl: acivityGymOfenItemsList[index].imageUrl,
                    title: acivityGymOfenItemsList[index].title,
                  ),
                );
              },
            );
          },
        ),
      ],
    );
  }
}
