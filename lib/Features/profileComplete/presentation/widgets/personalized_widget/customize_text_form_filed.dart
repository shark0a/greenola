import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';

class CustomizeTextFormFiled extends StatelessWidget {
  const CustomizeTextFormFiled({
    super.key,
    required this.activePrefixIcon,
    required this.activeSuffixIcon,
    this.prefixBGColor,
    this.prefixIcon,
    this.suffixIcon,
    this.suffixIconOnTap,
    required this.readOnly,
    this.controller,
    this.hintText,
    this.inputFormatters,
    this.textFiledOnTap,
    this.fillColor,
    this.validator,
  });

  final bool activePrefixIcon;
  final bool activeSuffixIcon;
  final bool readOnly;
  final Color? prefixBGColor;
  final Color? fillColor;
  final String? prefixIcon;
  final List<TextInputFormatter>? inputFormatters;
  final String? hintText;
  final String? suffixIcon;
  final TextEditingController? controller;

  final void Function()? textFiledOnTap;
  final void Function()? suffixIconOnTap;
  final String? Function(String?)? validator;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
      onTap: textFiledOnTap,
      controller: controller,
      readOnly: readOnly,
      style: AppStyles.medium14.copyWith(color: AppStyles.default_text),
      inputFormatters: inputFormatters,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: AppStyles.medium14.copyWith(color: AppStyles.default_text),

        prefixIcon: activePrefixIcon
            ? Padding(
                padding: const EdgeInsets.all(10),
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: ShapeDecoration(
                    color: prefixBGColor ?? AppStyles.PREFIX_CONTAINER_COLOR,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: prefixIcon == null
                      ? SizedBox.shrink()
                      : Image.asset(
                          prefixIcon!,
                          cacheHeight: 32,
                          cacheWidth: 32,
                        ),
                ),
              )
            : null,
        suffixIcon: activeSuffixIcon
            ? GestureDetector(
                onTap: suffixIconOnTap,
                child: suffixIcon == null
                    ? null
                    : Padding(
                        padding: EdgeInsets.symmetric(horizontal: 15.w),
                        child: Image.asset(
                          suffixIcon!,
                          color: AppStyles.Used_Text_Secondary,
                        ),
                      ),
              )
            : null,
        filled: true,
        fillColor: fillColor ?? AppStyles.Used_Foreground,
        border: _borderDecoration(),
        focusedBorder: _borderDecoration(),
        enabledBorder: _borderDecoration(),
      ),
    );
  }
}

OutlineInputBorder _borderDecoration() {
  return OutlineInputBorder(
    borderSide: BorderSide(
      width: 1,
      color: AppStyles.Used_Borders_dividers_Default,
    ),
    borderRadius: BorderRadius.circular(12.r),
  );
}
