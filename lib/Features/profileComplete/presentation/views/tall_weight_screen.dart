import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:greenola/Features/auth/presentation/widgets/customize_loding_indicator.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/tall_weight_widgets/customize_rule_list_view.dart';
import 'package:greenola/Features/profileComplete/presentation/manager/profile_complete_provider.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/customize_progress_indicator.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/identify_and_sub.dart';
import 'package:greenola/app/widgets/customize_app_bar.dart';
import 'package:greenola/app/widgets/primary_button.dart';
import 'package:greenola/generated/l10n.dart';
import 'package:provider/provider.dart';

class TallWeightScreen extends StatelessWidget {
  const TallWeightScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(393.w, 56.h),
        child: CustomizeAppBar(
          activeAction: false,
          activeLeading: true,
          leadingOnTap: () {
            context.canPop() ? context.pop() : null;
          },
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 24.h),
                    CustomizeProgressIndicator(width: 111.w),
                    SizedBox(height: 32.h),
                    const IdentifyAndSub(
                      title: 'Let’s Build Your Perfect Plan!',
                      subTitle:
                          'A few quick questions to design a plan that actually works for you',
                    ),
                    SizedBox(height: 40.h),
                    CustomizeRuleListView(),
                  ],
                ),
              ),
              SliverFillRemaining(
                hasScrollBody: false,
                child: Consumer<ProfileCompleteProvider>(
                  builder: (context, provider, child) => Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      SizedBox(
                        width: 393.w,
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}
