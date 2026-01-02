import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';

class CustomizeAppBar extends StatelessWidget {
  const CustomizeAppBar({
    super.key,
    required this.activeLeading,
    this.leadingOnTap,
    required this.activeAction,
  });
  final bool activeLeading;
  final void Function()? leadingOnTap;
  final bool activeAction;
  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppStyles.scaffoldBG,
      // foregroundColor: AppStyles.scaffoldBG,
      surfaceTintColor: AppStyles.scaffoldBG,
      centerTitle: true,

      leading: activeLeading
          ? Padding(
              padding: EdgeInsetsDirectional.only(start: 16.w),
              child: Column(
                mainAxisAlignment: .center,
                crossAxisAlignment: .center,
                children: [
                  GestureDetector(
                    onTap: leadingOnTap,

                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 8.h,
                      ),
                      decoration: ShapeDecoration(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                          side: BorderSide(
                            width: 1,
                            strokeAlign: 1,
                            color: AppStyles.Used_Borders_dividers_Default,
                          ),
                        ),
                      ),
                      child: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        // color: AppStyles.default_text,
                      ),
                    ),
                  ),
                ],
              ),
            )
          : const SizedBox.shrink(),
      title: Image.asset('assets/on_boarding/logo.png'),

      actions: [
        activeAction ? const SizedBox.shrink() : const SizedBox.shrink(),
      ],
    );
  }
}
