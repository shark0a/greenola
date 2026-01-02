import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/Features/auth/presentation/widgets/customize_loding_indicator.dart';
import 'package:greenola/Features/profileComplete/presentation/manager/profile_complete_provider.dart';
import 'package:greenola/Features/profileComplete/presentation/views/activity_screen.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/customize_progress_indicator.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/identify_and_sub.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/personalized_widget/personalize_form_filed.dart';
import 'package:greenola/app/widgets/customize_app_bar.dart';
import 'package:greenola/app/widgets/primary_button.dart';
import 'package:greenola/generated/l10n.dart';
import 'package:provider/provider.dart';

class PersonalizeScreen extends StatelessWidget {
  const PersonalizeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    log("isrebuild");
    final personalizeProvider = context.watch<ProfileCompleteProvider>();
    final GlobalKey<FormState> personalizeFormKey = GlobalKey<FormState>();
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(393.w, 56.h),
        child: CustomizeAppBar(
          leadingOnTap: () {},
          activeAction: false,
          activeLeading: false,
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            children: [
              SizedBox(height: 24.h),

              CustomizeProgressIndicator(width: 48.w),
              SizedBox(height: 32.h),
              Expanded(
                child: SingleChildScrollView(
                  physics: BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const IdentifyAndSub(
                        title: "How Do You Identify?",
                        subTitle:
                            "Helps personalize meal plans and fitness tips.",
                      ),
                      SizedBox(height: 24.h),
                      PersonalizeFormFiled(
                        provider: personalizeProvider,
                        formKey: personalizeFormKey,
                      ),
                    ],
                  ),
                ),
              ),
              Selector<ProfileCompleteProvider, bool>(
                selector: (_, v) => v.createPersonalizeProfileIsLoading,

                builder: (context, value, child) => value
                    ? CustomizeLodingIndicator()
                    : SizedBox(
                        width: 393.w,
                        child: CustomizePrimaryButton(
                          verticalPadding: 16.h,
                          onPressed: () {
                            if (personalizeFormKey.currentState!.validate()) {
                              personalizeProvider.createPersonalizeProfile(
                                context,
                              );
                            }
                          },
                          title: S.of(context).Next,
                          isactive: true,
                        ),
                      ),
              ),
              SizedBox(height: 16.h),
            ],
          ),
        ),
      ),
    );
  }
}
