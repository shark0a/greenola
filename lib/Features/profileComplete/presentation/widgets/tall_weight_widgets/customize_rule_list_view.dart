import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/Features/profileComplete/presentation/manager/profile_complete_provider.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/tall_weight_widgets/customize_rule_with_title.dart';
import 'package:provider/provider.dart';

class CustomizeRuleListView extends StatelessWidget {
  const CustomizeRuleListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ProfileCompleteProvider>(
      builder: (context, counsumerProv, child) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomizeRuleWithTitle(
            val: counsumerProv.heightController.toString(),
            provider: counsumerProv,
            onValueChanged: (value) {
              log(value.toString());
              counsumerProv.setHeightController(value: value);
            },
            // controller: counsumerProv.heightController,
            markerS: "CM",
            title: "How tall are you?",
          ),
          SizedBox(height: 32.h),
          CustomizeRuleWithTitle(
            val: counsumerProv.weightController.toString(),

            provider: counsumerProv,
            onValueChanged: (value) {
              log(value.toString());
              counsumerProv.setWeightController(value: value);
            },
            // controller: counsumerProv.,
            markerS: "KG",
            title: "How much do you weigh?",
          ),
          SizedBox(height: 32.h),
          CustomizeRuleWithTitle(
            val: counsumerProv.targetWeightController.toString(),

            provider: counsumerProv,
            onValueChanged: (value) {
              log(value.toString());
              counsumerProv.setTargtController(value: value);
            },
            // controller: counsumerProv.targetWeightController,
            markerS: "KG",
            title: "What’s your target weight?",
          ),
          SizedBox(height: 16.h),
        ],
      ),
    );
  }
}
