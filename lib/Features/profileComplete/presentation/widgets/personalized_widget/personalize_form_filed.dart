import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/Features/profileComplete/presentation/manager/profile_complete_provider.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/personalized_widget/birth_day_filed.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/personalized_widget/email_field.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/personalized_widget/genger_section.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/personalized_widget/user_name_fileds.dart';

class PersonalizeFormFiled extends StatelessWidget {
  const PersonalizeFormFiled({super.key, required this.provider, required this.formKey});
  final ProfileCompleteProvider provider;
  final GlobalKey<FormState> formKey;
  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UserNameFileds(provider: provider),
          SizedBox(height: 24.h),
          EmailField(provider: provider),
          SizedBox(height: 24.h),
          BirthDayFiled(provider: provider),
          SizedBox(height: 24.h),
          GengerSection(provider: provider),
          SizedBox(height: 24.h),
        ],
      ),
    );
  }
}
