import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/Features/auth/presentation/widgets/customize_app_bar.dart';
import 'package:greenola/Features/profileComplete/presentation/manager/profile_complete_provider.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/customize_progress_indicator.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/identify_and_sub.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/personalized_widget/personalize_form_filed.dart';
import 'package:provider/provider.dart';

class PersonalizeScreen extends StatelessWidget {
  const PersonalizeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    log("isrebuild");
    final personalizeProvider = context.watch<ProfileCompleteProvider>();
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                SizedBox(height: 30.h),
                CustomizeAppBar( activeAction: false, activeLeading: false),

                SizedBox(height: 24.h),
                CustomizeProgressIndicator(),
                SizedBox(height: 32.h),
                IdentifyAndSub(
                  title: "How Do You Identify?",
                  subTitle: "Helps personalize meal plans and fitness tips.",
                ),
                SizedBox(height: 24.h),
                PersonalizeFormFiled(provider: personalizeProvider),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
