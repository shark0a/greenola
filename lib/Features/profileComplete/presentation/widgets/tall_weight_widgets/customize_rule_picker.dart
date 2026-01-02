import 'package:flutter/material.dart';
import 'package:flutter_ruler_picker/flutter_ruler_picker.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';

class CustomizeRulePicker extends StatelessWidget {
  const CustomizeRulePicker({
    super.key,
    required this.markerS,
    this.controller,
    required this.ranges,
    required this.onValueChanged,
  });
  final String markerS;
  final RulerPickerController? controller;
  final List<RulerRange> ranges;
  final void Function(num) onValueChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      clipBehavior: Clip.hardEdge,
      decoration: ShapeDecoration(
        color: AppStyles.Used_Foreground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomRight: Radius.circular(12),
            bottomLeft: Radius.circular(12),
          ),
        ),
      ),
      child: RulerPicker(
        controller: controller,

        onBuildRulerScaleText: (index, value) {
          return value.toInt().toString();
        },
        ranges: ranges,
        scaleLineStyleList: [
          ScaleLineStyle(
            color: AppStyles.Used_Text_Secondary,
            width: 1,
            height: 20.h,
            scale: 0,
          ),
          ScaleLineStyle(
            color: AppStyles.Used_Text_Secondary,
            width: 1,
            height: 4.h,
            scale: 5,
          ),
        ],
        rulerBackgroundColor: AppStyles.Used_Foreground,
        onValueChanged: onValueChanged,
        width: MediaQuery.of(context).size.width,
        height: 60.h,
        rulerMarginTop: 4.h,
        marker: Column(
          children: [
            Container(
              width: 2.w,
              height: 30.h,
              decoration: BoxDecoration(color: AppStyles.primaryColor),
            ),
            SizedBox(height: 10.h),

            AnimatedBuilder(
              animation: controller ?? AlwaysStoppedAnimation(0),
              builder: (context, child) {
                num displayVal = 0;
                try {
                  displayVal = controller?.value ?? 0;
                } catch (e) {
                  displayVal = 0;
                }
                final val = displayVal.toInt();
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                  decoration: BoxDecoration(
                    color: AppStyles.Used_Foreground,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text("$val $markerS", style: AppStyles.regular14),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
