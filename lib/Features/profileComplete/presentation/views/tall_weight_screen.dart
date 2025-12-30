import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:greenola/Features/auth/presentation/widgets/customize_app_bar.dart';
import 'package:greenola/Features/auth/presentation/widgets/customize_loding_indicator.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/tall_weight_widgets/customize_rule_with_title.dart';
import 'package:greenola/Features/profileComplete/presentation/manager/profile_complete_provider.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/customize_progress_indicator.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/identify_and_sub.dart';
import 'package:greenola/app/widgets/primary_button.dart';
import 'package:greenola/generated/l10n.dart';
import 'package:provider/provider.dart';

class TallWeightScreen extends StatelessWidget {
  const TallWeightScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProfileCompleteProvider>();
    return Scaffold(
      body: SafeArea(
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 30.h),
                      CustomizeAppBar(
                        activeAction: false,
                        activeLeading: true,
                        leadingOnTap: () {
                          context.canPop() ? context.pop() : null;
                        },
                      ),
                      SizedBox(height: 24),
                      const CustomizeProgressIndicator(width: 111),
                      SizedBox(height: 32.h),
                      const IdentifyAndSub(
                        title: 'Let’s Build Your Perfect Plan!',
                        subTitle:
                            'A few quick questions to design a plan that actually works for you',
                      ),
                      SizedBox(height: 40.h),
                      CustomizeRuleWithTitle(
                        onValueChanged: (value) {
                          log(value.toString());
                          provider.changeControllerValue(
                            controller: provider.heightController,
                            value: value,
                          );
                        },
                        controller: provider.heightController,
                        markerS: "CM",
                        title: "How tall are you?",
                      ),
                      SizedBox(height: 32.h),
                      CustomizeRuleWithTitle(
                        onValueChanged: (value) {
                          log(value.toString());
                          provider.changeControllerValue(
                            controller: provider.weightController,
                            value: value,
                          );
                        },
                        controller: provider.weightController,
                        markerS: "KG",
                        title: "How much do you weigh?",
                      ),
                      SizedBox(height: 32.h),
                      CustomizeRuleWithTitle(
                        onValueChanged: (value) {
                          log(value.toString());
                          provider.changeControllerValue(
                            controller: provider.targetWeightController,
                            value: value,
                          );
                        },
                        controller: provider.targetWeightController,
                        markerS: "KG",
                        title: "What’s your target weight?",
                      ),
                    ],
                  ),
                ),
                SliverFillRemaining(
                  hasScrollBody: false,
                  fillOverscroll: false,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: provider.createTallWeightIsLoading
                            ? CustomizeLodingIndicator()
                            : CustomizePrimaryButton(
                                verticalPadding: 16.h,
                                title: S.of(context).Next,
                                isactive: true,
                                onPressed: () {
                                  provider.createTallWeightProfile(context);
                                },
                              ),
                      ),
                      SizedBox(height: 16.h),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
