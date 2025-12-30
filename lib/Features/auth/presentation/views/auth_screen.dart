import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/Features/auth/presentation/manager/auth_provider.dart';
import 'package:greenola/Features/auth/presentation/widgets/auth_bottom_sheet_content.dart';
import 'package:greenola/Features/auth/presentation/widgets/auth_customize_form_filed.dart';
import 'package:greenola/app/widgets/customize_back_ground_container.dart';
import 'package:greenola/app/widgets/customize_transparent_container.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';
import 'package:greenola/generated/l10n.dart';
import 'package:provider/provider.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: CustomizeBackGroundContainer(
        backgroundImageUrl: 'assets/auth_assets/auth_BG.png',
        child: SafeArea(
          child: Consumer<AuthProvider>(
            builder: (context, provider, _) {
              return Stack(
                textDirection: .ltr,
                fit: StackFit.expand,
                children: [
                  Positioned(
                    left: 16.w,
                    right: 16.w,
                    bottom: 24.h,
                    child: AuthCustomizeFormFiled(
                      onTextFieldTap: () {
                        if (!provider.isBottomSheetOpen) {
                          _showAuthBottomSheet(context, provider);
                        }
                      },
                    ),
                  ),
                  Positioned(
                    right: 16.w,
                    top: 24.h,
                    child: CustomizeTransparentContainer(
                      onTap: () {},
                      colorBG: AppStyles.seconedTransParentColor,
                      colorBorderSide: Colors.transparent,
                      horizontalPadding: 16.w,
                      verticalPadding: 10.h,
                      child: Text(
                        S.of(context).Skiplogin,
                        style: AppStyles.medium12,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  void _showAuthBottomSheet(BuildContext context, AuthProvider provider) {
    if (provider.isBottomSheetOpen) return;
    provider.setBottomSheetOpen(true);
    showModalBottomSheet(
      sheetAnimationStyle: AnimationStyle(
        curve: Curves.easeInOutCubic,
        duration: Duration(milliseconds: 250),
      ),
      context: context,
      backgroundColor: AppStyles.scaffoldBG,

      isDismissible: true,
      isScrollControlled: true,
      enableDrag: true,
      builder: (_) => ChangeNotifierProvider.value(
        value: provider,
        child: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: AuthBottomSheetContent(),
        ),
      ),
    ).whenComplete(() {
      if (context.mounted) {
        provider.setBottomSheetOpen(false);
      }
    });
  }
}
