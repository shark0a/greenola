import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/Features/profileComplete/presentation/manager/profile_complete_provider.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/tall_weight_widgets/customize_rule_with_title.dart';
import 'package:provider/provider.dart';

class CustomizeRuleListView extends StatelessWidget {
  const CustomizeRuleListView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<ProfileCompleteProvider>(
      builder: (context, counsumerProv, child) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomizeRuleWithTitle(
            provider: counsumerProv,
            onValueChanged: (value) {
              log(value.toString());
              counsumerProv.changeControllerValue(
                controller: counsumerProv.heightController,
                value: value,
              );
            },
            controller: counsumerProv.heightController,
            markerS: "CM",
            title: "How tall are you?",
          ),
          SizedBox(height: 32.h),
          CustomizeRuleWithTitle(
            provider: counsumerProv,
            onValueChanged: (value) {
              log(value.toString());
              counsumerProv.changeControllerValue(
                controller: counsumerProv.weightController,
                value: value,
              );
            },
            controller: counsumerProv.weightController,
            markerS: "KG",
            title: "How much do you weigh?",
          ),
          SizedBox(height: 32.h),
          CustomizeRuleWithTitle(
            provider: counsumerProv,
            onValueChanged: (value) {
              log(value.toString());
              counsumerProv.changeControllerValue(
                controller:
                    counsumerProv.targetWeightController,
                value: value,
              );
            },
            controller: counsumerProv.targetWeightController,
            markerS: "KG",
            title: "What’s your target weight?",
          ),
          SizedBox(height: 16.h),
        ],
      ),
    );
  }
}
