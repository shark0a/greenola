import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:greenola/Features/profileComplete/presentation/manager/profile_complete_provider.dart';
import 'package:greenola/Features/profileComplete/presentation/views/activity_screen.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/allergens_widgets/allergens_and_warninng_contaioner.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/allergens_widgets/allergens_button.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/allergens_widgets/allergens_radio_button.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/customize_progress_indicator.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/identify_and_sub.dart';
import 'package:greenola/app/widgets/customize_app_bar.dart';
import 'package:provider/provider.dart';

class AllergensScreen extends StatelessWidget {
  const AllergensScreen({super.key});

  @override
  Widget build(BuildContext context) {
    log("is rebuild AllergensScreen");
    final provider = context.read<ProfileCompleteProvider>();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await provider.getAllergensCategories(context);
    });

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(393.w, 56.h),
        child: CustomizeAppBar(
          activeLeading: true,
          activeAction: false,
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
            shrinkWrap: true,
            scrollBehavior: MaterialScrollBehavior(),
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    SizedBox(height: 24.h),
                    CustomizeProgressIndicator(width: 347.w),
                    SizedBox(height: 32.h),
                    IdentifyAndSub(
                      title: "Do you have any food allergies?",
                      subTitle:
                          'Your safety is important. Please tell us if you have any food allergies or severe intolerances.',
                    ),
                    SizedBox(height: 16.h),
                    AllergensRadioButton(provider: provider),
                    SizedBox(height: 32.h),
                    AllergensAndWarninngContaioner(provider: provider),
                  ],
              ),
              ),
              SliverFillRemaining(
                hasScrollBody: false,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    AllergensButton(
                      onTap: () async {
                        await provider.createAllergensCategories(context);
                      },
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
