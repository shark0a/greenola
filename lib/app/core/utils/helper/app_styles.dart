import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppStyles {
  static const Color scaffoldBG = Color(0xffFFFFFF);
  static const Color primaryColor = Color(0xff24B25D);
  static const Color text_primary_Button = Color(0xffFFFFFF);
  static const Color default_text = Color(0xFF181818);
  static const Color disable_button = Color(0xffE9F7EF);
  static const Color Used_Buttons_Disabled = Color(0xFFE9F7EF);
  static const Color Used_Text_Secondary = Color(0xFFABABAB);
  static const Color Used_Borders_dividers_Default = Color(0xFFE5E5E5);
  static const Color seconedTransParentColor = Colors.black45;
  static const Color Used_Foreground = Color(0xFfF7F7F7);
  static const Color PREFIX_CONTAINER_COLOR = Color(0x19EE7D46);
  static const Color PREFIX_CONTAINER_SOCEND_COLOR = Color(0x19009A44);
  static const Color Used_Brand_colors_Protein = Color(0xFFEE7D46);
  static const Color Used_Brand_colors_Carb = Color(0xFF17765D);
  static const Color Used_Brand_colors_Fat = Color(0xFFEDB02C);
  static const Color Used_Brand_colors_Caloraies = Color(0xff24B25D);

  static TextStyle get medium16 => TextStyle(
    color: Colors.white,
    fontSize: 16.sp,
    fontFamily: 'IBM Plex Sans Arabic',
    fontWeight: FontWeight.w500,
  );
  static TextStyle get medium18 => TextStyle(
    color: const Color(0xFF181818) /* Used-Icons-Default-text */,
    fontSize: 18,
    fontFamily: 'IBM Plex Sans Arabic',
    fontWeight: FontWeight.w500,
  );

  static TextStyle get medium14 => TextStyle(
    color: const Color(0xFFF7F7F7),
    fontSize: 14.sp,
    fontFamily: 'IBM Plex Sans Arabic',
    fontWeight: FontWeight.w500,
  );

  static TextStyle get medium12 => TextStyle(
    color: Colors.white,
    fontSize: 12.sp,
    fontFamily: 'IBM Plex Sans Arabic',
    fontWeight: FontWeight.w500,
  );

  static TextStyle get regular18 => TextStyle(
    color: const Color(0xFF181818),
    fontSize: 18.sp,
    fontFamily: 'IBM Plex Sans Arabic',
    fontWeight: FontWeight.w400,
  );

  static TextStyle get regular18Bold => TextStyle(
    color: const Color(0xFF181818),
    fontSize: 18.sp,
    fontFamily: 'IBM Plex Sans Arabic',
    fontWeight: FontWeight.w700,
  );
  static TextStyle get regular16 => TextStyle(
    color: const Color(0xFFABABAB) /* Used-Text-Secondary */,
    fontSize: 15.sp,
    fontFamily: 'IBM Plex Sans Arabic',
    fontWeight: FontWeight.w400,
  );
  static TextStyle get regular14 => TextStyle(
    color: Colors.black,
    fontSize: 14.sp,
    fontFamily: 'IBM Plex Sans Arabic',
    fontWeight: FontWeight.w500,
  );
  static TextStyle get regular12 => TextStyle(
    color: const Color(0xFFABABAB) /* Used-Text-Secondary */,
    fontSize: 12.sp,
    fontFamily: 'IBM Plex Sans Arabic',
    fontWeight: FontWeight.w400,
  );
}
