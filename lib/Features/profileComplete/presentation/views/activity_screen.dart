import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:greenola/Features/auth/presentation/widgets/customize_app_bar.dart';
import 'package:greenola/Features/auth/presentation/widgets/customize_loding_indicator.dart';
import 'package:greenola/Features/profileComplete/data/models/activity_models/acivity_items_model.dart';
import 'package:greenola/Features/profileComplete/presentation/manager/profile_complete_provider.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/activity_widgets/customize_activity_grid_view.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/activity_widgets/customize_ativity_goals_target_list_view.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/activity_widgets/customize_used_container.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/customize_progress_indicator.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/identify_and_sub.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';
import 'package:greenola/app/widgets/customize_header_text.dart';
import 'package:greenola/app/widgets/primary_button.dart';
import 'package:provider/provider.dart';

class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProfileCompleteProvider>();
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: IntrinsicHeight(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            SizedBox(height: 30.h),
                            CustomizeAppBar(
                              leadingOnTap: () {
                                context.pop();
                              },
                              activeAction: false,
                              activeLeading: true,
                            ),
                            SizedBox(height: 24.h),
                            CustomizeProgressIndicator(width: 240),
                            SizedBox(height: 32.h),
                            IdentifyAndSub(
                              title: "What’s Your Activity Vibe and Goal?",
                              subTitle:
                                  'Choose your vibe – we’ll handle the calorie math.',
                            ),
                            SizedBox(height: 40.h),
                            CustomizeActivityGridView(provider: provider),
                            SizedBox(height: 32.h),
                            CustomizeAtivityGoalsTargetListView(
                              provider: provider,
                            ),
                          ],
                        ),
                        Padding(
                          padding: EdgeInsets.only(bottom: 16.h),
                          child: SizedBox(
                            width: double.infinity,
                            child: provider.createActivitytIsLoading
                                ? CustomizeLodingIndicator()
                                : CustomizePrimaryButton(
                                    verticalPadding: 16.h,
                                    title: "Keep going! 🔥",
                                    isactive: true,
                                    onPressed: () {
                                      provider.createActivityProfile(context);
                                    },
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
