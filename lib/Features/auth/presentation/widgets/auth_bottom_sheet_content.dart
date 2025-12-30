import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:greenola/Features/auth/presentation/manager/auth_provider.dart';
import 'package:greenola/Features/auth/presentation/widgets/auth_customize_form_filed.dart';

class AuthBottomSheetContent extends StatefulWidget {
  const AuthBottomSheetContent({super.key});

  @override
  State<AuthBottomSheetContent> createState() => _AuthBottomSheetContentState();
}

class _AuthBottomSheetContentState extends State<AuthBottomSheetContent> {
  bool _focused = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_focused) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        final provider = Provider.of<AuthProvider>(context, listen: false);
        if (provider.isBottomSheetOpen) {
          FocusScope.of(context).requestFocus(provider.phoneNumberFocusNode);
        }
      });
      _focused = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24.r),
          topRight: Radius.circular(24.r),
        ),
      ),
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40.w,
                height: 4.h,
                margin: EdgeInsets.only(bottom: 16.h),
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
            ),
            AuthCustomizeFormFiled(),
          ],
        ),
      ),
    );
  }
}
