import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/Features/profileComplete/presentation/manager/profile_complete_provider.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/personalized_widget/customize_text_form_filed.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';

class GengerSection extends StatelessWidget {
  const GengerSection({super.key, required this.provider});
  final ProfileCompleteProvider provider;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          'What\'s your gender ',
          style: AppStyles.medium16.copyWith(color: AppStyles.default_text),
        ),
        SizedBox(height: 16.h),
        Row(
          children: List.generate(
            2,
            (index) => Expanded(
              child: Padding(
                padding: EdgeInsets.only(right: index == 0 ? 12 : 0),
                child: CustomizeTextFormFiled(
                  textFiledOnTap: () {
                    provider.togglegenderType(index);
                  },
                  fillColor: index == provider.genderTypeIndex
                      ? AppStyles.Used_Buttons_Disabled
                      : null,
                  hintText: index == 0 ? "Male" : 'Female',
                  readOnly: true,
                  activePrefixIcon: true,
                  prefixIcon: index == 0
                      ? 'assets/auth_assets/male_avatar.png'
                      : "assets/auth_assets/female_avatar.png",
                  prefixBGColor: AppStyles.PREFIX_CONTAINER_SOCEND_COLOR,
                  activeSuffixIcon: false,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
