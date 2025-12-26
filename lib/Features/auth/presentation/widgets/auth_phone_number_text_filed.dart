import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:greenola/Features/auth/presentation/widgets/prefix_flag_and_country_row.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';
import 'package:greenola/app/core/utils/helper/text_edit_formater.dart';
import 'package:greenola/generated/l10n.dart';

class AuthPhoneNumberTextField extends StatelessWidget {
  const AuthPhoneNumberTextField({
    super.key,
    this.controller,
    this.validateFunction,
    this.onTap,
    required this.focusNode,
  });
  final TextEditingController? controller;
  final Function? validateFunction;
  final void Function()? onTap;
  final FocusNode focusNode;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      focusNode: focusNode,
      onTap: onTap,
      onChanged: (value) {
        validateFunction!();
      },
      onFieldSubmitted: (value) {
        if (context.canPop()) {
          context.pop();
        }
      },

      controller: controller,
      inputFormatters: [SaudiLocalPhoneFormatter()],
      keyboardType: TextInputType.phone,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
        hintText: S.of(context).Phonenumber,
        hintStyle: AppStyles.medium16.copyWith(
          color: AppStyles.Used_Borders_dividers_Default,
        ),
        filled: true,
        fillColor: AppStyles.scaffoldBG,
        prefixIcon: PrefixFlagAndCountryRow(),
        border: _bordeeDecoreation(),
        enabledBorder: _bordeeDecoreation(),
        focusedBorder: _bordeeDecoreation(),
      ),
    );
  }
}

OutlineInputBorder _bordeeDecoreation() {
  return OutlineInputBorder(
    borderSide: BorderSide(
      width: 1,
      color: AppStyles.Used_Borders_dividers_Default,
      strokeAlign: 1,
    ),
    borderRadius: BorderRadius.circular(12.r),
  );
}
