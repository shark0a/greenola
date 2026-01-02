import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/Features/profileComplete/data/models/user_caloreis_models/goals_data_model.dart';
import 'package:greenola/Features/profileComplete/presentation/manager/profile_complete_provider.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/user_calories_widgets/customize_continer_with_title_and_sub_title.dart';

class UserJournyListView extends StatelessWidget {
  const UserJournyListView({super.key, required this.provider});

  final ProfileCompleteProvider provider;

  @override
  Widget build(BuildContext context) {
    final goal = provider.userCaloriesAndMacrosResponse?.goal ?? 'lose_weight';

    final goalData = goalMapper(goal);

    return Row(
      children: [
        Expanded(
          child: CustomizeContinerWithTitleAndSubTitle(
            title: goalData.title,
            subTitle: goalData.subTitle,
            imageUrl: goalData.image,
          ),
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: CustomizeContinerWithTitleAndSubTitle(
            title: 'Target Weight',
            subTitle:
                '${provider.userCaloriesAndMacrosResponse?.targetWeight ?? 0} kg',
            imageUrl: 'assets/auth_assets/target.png',
          ),
        ),
      ],
    );
  }
}
