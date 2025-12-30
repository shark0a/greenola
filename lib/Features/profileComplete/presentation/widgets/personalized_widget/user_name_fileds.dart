import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/Features/profileComplete/presentation/manager/profile_complete_provider.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/personalized_widget/customize_text_form_filed.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';
import 'package:greenola/app/core/utils/helper/validator_methods.dart';

class UserNameFileds extends StatelessWidget {
  const UserNameFileds({super.key, required this.provider});
  final ProfileCompleteProvider provider;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,

      children: [
        Text(
          'Your name',
          style: AppStyles.medium16.copyWith(color: AppStyles.default_text),
        ),
        SizedBox(height: 16.h),
        Row(
          children: [
            Expanded(
              child: CustomizeTextFormFiled(
                validator: ValidatorMethods.nameValidator,
                controller: provider.firstNameController,
                hintText: 'First name',
                readOnly: false,
                activePrefixIcon: false,
                activeSuffixIcon: false,
              ),
            ),
            SizedBox(width: 13),
            Expanded(
              child: CustomizeTextFormFiled(
                validator: ValidatorMethods.nameValidator,
                controller: provider.lastNameController,
                hintText: 'Second name',
                readOnly: false,
                activePrefixIcon: false,
                activeSuffixIcon: false,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
