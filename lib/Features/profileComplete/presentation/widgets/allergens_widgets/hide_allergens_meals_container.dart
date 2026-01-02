import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:greenola/Features/profileComplete/presentation/manager/profile_complete_provider.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';
import 'package:greenola/app/widgets/customize_alert_button.dart';
import 'package:provider/provider.dart';

class HideAllergensMealsContainer extends StatelessWidget {
  const HideAllergensMealsContainer({super.key});
  @override
  Widget build(BuildContext context) {
    final provider = context.read<ProfileCompleteProvider>();
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.w),
      decoration: ShapeDecoration(
        color: AppStyles.Used_Foreground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
          side: BorderSide(color: AppStyles.Used_Borders_dividers_Default),
        ),
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Text(
                "Hide Allergen Meals",
                style: AppStyles.medium14.copyWith(
                  color: AppStyles.default_text,
                ),
              ),
              Selector<ProfileCompleteProvider, bool>(
                selector: (_, p) => p.hideAllergesMeals,
                builder: (context, hideAllergesMeals, child) => CupertinoSwitch(
                  value: hideAllergesMeals,
                  
                  onChanged: (value) {
                    value
                        ? showDialog(
                            builder: (context) {
                              return CustomizeAlertDialog(provider: provider);
                            },
                            context: context,
                          )
                        : provider.toggleHideAllergesMeals();
                  },
                  activeTrackColor: Colors.green,
                  // activeColor: Colors.green,
                  inactiveTrackColor: Colors.grey.shade300,
                ),
              ),
            ],
          ),
          SizedBox(
            width: 281.w,
            child: Text(
              "This will hide meals containing your selected allergens and may limit your menu options.",
              style: AppStyles.regular12,
            ),
          ),
        ],
      ),
    );
  }
}

class CustomizeAlertDialog extends StatelessWidget {
  const CustomizeAlertDialog({super.key, this.provider});
  final dynamic provider;
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      iconPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
      titlePadding: EdgeInsets.only(bottom: 40.h, right: 16.w, left: 16.w),
      backgroundColor: AppStyles.scaffoldBG,
      buttonPadding: EdgeInsets.only(bottom: 24.h, right: 16.w, left: 16.w),
      icon: Center(
        child: Image.asset("assets/auth_assets/warrning_dialog.png"),
      ),
      title: Column(
        children: [
          Text(
            'Hide Allergen Meals?',
            style: AppStyles.medium18.copyWith(
              color: AppStyles.default_text,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            "This feature affects meals based on allergens. You can adjust it in settings anytime.",
            style: AppStyles.regular14.copyWith(
              color: AppStyles.Used_Text_Secondary,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
      actions: [
        Row(
          children: [
            Expanded(
              child: CustomizeAlertButton(
                onTap: () {
                  context.pop();
                },
                color: Colors.transparent,
                tilte: 'Cancel',
                titlecolor: AppStyles.primaryColor,
                borderSidecolor: AppStyles.primaryColor,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: CustomizeAlertButton(
                onTap: () async {
                  provider.toggleHideAllergesMeals();
                  context.pop();
                },
                color: AppStyles.primaryColor,
                tilte: 'Yes, hide',
                titlecolor: AppStyles.scaffoldBG,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
