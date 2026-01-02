import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:greenola/Features/auth/presentation/widgets/customize_forground_container.dart';
import 'package:greenola/Features/profileComplete/presentation/manager/profile_complete_provider.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/identify_and_sub.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/user_calories_widgets/calorie_dashboard.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/user_calories_widgets/user_journy_list_view.dart';
import 'package:greenola/app/core/Routes/app_routes.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';
import 'package:greenola/app/widgets/customize_app_bar.dart';
import 'package:greenola/app/widgets/customize_header_text.dart';
import 'package:greenola/app/widgets/primary_button.dart';
import 'package:greenola/generated/l10n.dart';
import 'package:provider/provider.dart';

class UserCaloriesScreen extends StatelessWidget {
  const UserCaloriesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final provider = context.read<ProfileCompleteProvider>();
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(393.w, 56.h),
        child: CustomizeAppBar(activeLeading: false, activeAction: false),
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
                    IdentifyAndSub(
                      title: 'Your Personalized Nutrition Plan',
                      subTitle:
                          'You can edit these recommendations anytime in the app',
                      crossAxisAlignment: CrossAxisAlignment.center,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 24.h),
                    CalorieDashboard(
                      calories:
                          provider.userCaloriesAndMacrosResponse?.calories ??
                          100,
                      carbPresentage:
                          provider
                              .userCaloriesAndMacrosResponse
                              ?.macros
                              .carbs ??
                          11,
                      proteinPresentage:
                          provider
                              .userCaloriesAndMacrosResponse
                              ?.macros
                              .protein ??
                          11,
                      fatPresentage:
                          provider.userCaloriesAndMacrosResponse?.macros.fats ??
                          11,
                    ),
                    SizedBox(height: 26.h),
                    CustomizeHeaderText(
                      title: "Your Fitness Journey",
                      fontSize: 18,
                    ),
                    SizedBox(height: 16.h),
                    UserJournyListView(provider: provider),
                    SizedBox(height: 24.h),
                    CustomizeForgroundContainer(
                      verticalpadding: 10.h,
                      child: Row(
                        children: [
                          Image.asset("assets/auth_assets/Tip_icon.png"),
                          SizedBox(width: 11.w),
                          Text(
                            "Focus on high protein foods to support muscle growth",
                            style: AppStyles.medium12.copyWith(
                              color: AppStyles.Used_Text_Secondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 35.h),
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
                        child: CustomizePrimaryButton(
                          verticalPadding: 16.h,
                          title: S.of(context).Continue,
                          isactive: true,
                          onPressed: () {
                            context.go(AppRoutes.kHomeScreen);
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
