import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:greenola/Features/auth/presentation/widgets/customize_loding_indicator.dart';
import 'package:greenola/Features/profileComplete/presentation/manager/profile_complete_provider.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/activity_widgets/customize_activity_grid_view.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/activity_widgets/customize_ativity_goals_target_list_view.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/customize_progress_indicator.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/identify_and_sub.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';
import 'package:greenola/app/widgets/customize_app_bar.dart';
import 'package:greenola/app/widgets/primary_button.dart';
import 'package:greenola/generated/l10n.dart';
import 'package:provider/provider.dart';

class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<ProfileCompleteProvider>();
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(393.w, 56.h),
        child: CustomizeAppBar(
          leadingOnTap: () {
            context.pop();
          },
          activeAction: false,
          activeLeading: true,
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: CustomScrollView(
            physics: BouncingScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    SizedBox(height: 24.h),
                    CustomizeProgressIndicator(width: 240.w),
                    SizedBox(height: 32.h),
                    Column(
                      children: [
                        IdentifyAndSub(
                          title: "What’s Your Activity Vibe and Goal?",
                          subTitle:
                              'Choose your vibe – we’ll handle the calorie math.',
                        ),
                        SizedBox(height: 40.h),
                        CustomizeActivityGridView(),
                        SizedBox(height: 32.h),
                        CustomizeAtivityGoalsTargetListView(),
                      ],
                    ),
                    SizedBox(height: 32.h),
                  ],
                ),
              ),
              SliverFillRemaining(
                hasScrollBody: false,
                child: Column(
                  mainAxisAlignment: .end,
                  children: [
                    SizedBox(
                      width: 361.w,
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
                    SizedBox(height: 16.h),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
