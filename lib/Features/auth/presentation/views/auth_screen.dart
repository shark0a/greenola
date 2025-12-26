import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:greenola/Features/auth/presentation/manager/auth_provider.dart';
import 'package:greenola/Features/auth/presentation/widgets/auth_bottom_sheet_content.dart';
import 'package:greenola/Features/auth/presentation/widgets/auth_customize_form_filed.dart';
import 'package:greenola/Features/onBoarding/presentation/widgets/customize_back_ground_container.dart';
import 'package:greenola/Features/onBoarding/presentation/widgets/customize_transparent_container.dart';
import 'package:greenola/app/core/Routes/app_routes.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';
import 'package:greenola/generated/l10n.dart';
import 'package:provider/provider.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AuthProvider>();
    if (provider.shouldShowBottomSheet) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) {
          _showAuthBottomSheet(context, provider);
        }
      });
    }
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: CustomizeBackGroundContainer(
        backgroundImageUrl: 'assets/auth_assets/auth_BG.png',
        child: SafeArea(
          child: Stack(
            children: [
              Positioned(
                left: 16.w,
                right: 16.w,
                bottom: 24.h,
                child: AuthCustomizeFormFiled(
                  key: UniqueKey(),

                  authProvider: provider,
                ),
              ),
              Positioned(
                right: 16.w,
                top: 24.h,
                child: CustomizeTransparentContainer(
                  onTap: () {
                    context.push(AppRoutes.kHomeScreen);
                  },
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
          ),
        ),
      ),
    );
  }
}

//show buttom sheet method
void _showAuthBottomSheet(BuildContext context, AuthProvider provider) {
  if (provider.isBottomSheetOpen) return;

  provider.setBottomSheetOpen(true);

  showModalBottomSheet(
    context: context,
    backgroundColor: AppStyles.scaffoldBG,
    isDismissible: true,
    isScrollControlled: true,
    sheetAnimationStyle: AnimationStyle(
      curve: Curves.easeInOut,
      reverseCurve: Curves.easeInOut,
      duration: Duration(milliseconds: 300),
    ),
    enableDrag: true,
    builder: (bottomSheetContext) => ChangeNotifierProvider.value(
      value: provider,
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: AuthBottomSheetContent(authProvider: provider),
      ),
    ),
  ).whenComplete(() {
    provider.hideAuthBottomSheet();
  });
}
