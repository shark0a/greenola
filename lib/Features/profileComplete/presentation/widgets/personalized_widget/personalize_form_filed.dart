
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/Features/profileComplete/presentation/manager/profile_complete_provider.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/personalized_widget/birth_day_filed.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/personalized_widget/email_field.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/personalized_widget/genger_section.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/personalized_widget/user_name_fileds.dart';
import 'package:greenola/app/widgets/primary_button.dart';
import 'package:greenola/generated/l10n.dart';

class PersonalizeFormFiled extends StatelessWidget {
  const PersonalizeFormFiled({super.key, required this.provider});
  final ProfileCompleteProvider provider;
  @override
  Widget build(BuildContext context) {
    GlobalKey<FormState> personalizeFormKey = GlobalKey<FormState>();
    return Form(
      key: personalizeFormKey,
      child: Column(
        crossAxisAlignment: .start,
        children: [
          UserNameFileds(provider: provider),
          SizedBox(height: 24.h),
          EmailField(provider: provider),
          SizedBox(height: 24.h),
          BirthDayFiled(provider: provider),
          SizedBox(height: 24.h),
          GengerSection(provider: provider),
          SizedBox(height: 43.h),
          SizedBox(
            width: double.infinity,

            child: CustomizePrimaryButton(
              verticalPadding: 16.h,
              onPressed: () {
                if (personalizeFormKey.currentState!.validate()) {
                  provider.createPersonalizeProfile(context);
                }
              },
              title: S.of(context).Next,
              isactive: true,
            ),
          ),
        ],
      ),
    );
  }
}
