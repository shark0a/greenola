import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/Features/auth/presentation/widgets/customize_forground_container.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';

class CustomizeContinerWithTitleAndSubTitle extends StatelessWidget {
  const CustomizeContinerWithTitleAndSubTitle({
    super.key,
    required this.imageUrl,
    this.title,
    this.subTitle,
  });
  final String imageUrl;
  final String? title;
  final String? subTitle;
  @override
  Widget build(BuildContext context) {
    return CustomizeForgroundContainer(
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: ShapeDecoration(
              color: AppStyles.Used_Buttons_Disabled,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
            child: Image.asset(imageUrl),
          ),
          SizedBox(width: 8.w),
          Column(
            crossAxisAlignment: .start,
            children: [
              title == null
                  ? SizedBox.shrink()
                  : Text(
                      title ?? '',
                      style: AppStyles.medium12.copyWith(
                        color: AppStyles.default_text,
                      ),
                    ),
              subTitle == null
                  ? SizedBox.fromSize()
                  : Text(
                      subTitle ?? '',
                      style: AppStyles.medium14.copyWith(
                        color: AppStyles.Used_Brand_colors_Caloraies,
                      ),
                    ),
            ],
          ),
        ],
      ),
    );
  }
}
// assets/auth_assets/loose_w.png
// assets/auth_assets/stay_fit.png
// assets/auth_assets/gain.png
// assets/auth_assets/target.png