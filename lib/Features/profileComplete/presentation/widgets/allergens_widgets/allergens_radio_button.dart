import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:greenola/Features/profileComplete/data/models/alleregens_models/allergens_enum_model.dart';
import 'package:greenola/Features/profileComplete/presentation/manager/profile_complete_provider.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';
import 'package:provider/provider.dart';

class AllergensRadioButton extends StatelessWidget {
  const AllergensRadioButton({super.key, required this.provider});

  final ProfileCompleteProvider provider;

  @override
  Widget build(BuildContext context) {
    return Selector<ProfileCompleteProvider, AllergensChoice>(
      selector: (_, p) => p.allergensselected,
      builder: (context, value, child) => RadioGroup<AllergensChoice>(
        groupValue: value,
        onChanged: (value) {
          log("${provider.allergensselected.index}");
          provider.change(value!);
        },
        child: Row(
          children: [
            Expanded(
              child: CustomizeAllergensRadioButton(
                title: "No, I don't have",
                value: AllergensChoice.no,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: CustomizeAllergensRadioButton(
                title: "Yes, I have",
                value: AllergensChoice.yes,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomizeAllergensRadioButton extends StatelessWidget {
  const CustomizeAllergensRadioButton({
    super.key,
    required this.title,
    required this.value,
  });
  final String title;
  final AllergensChoice value;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: ShapeDecoration(
        color: AppStyles.Used_Foreground,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Radio<AllergensChoice>(
            activeColor: AppStyles.primaryColor,
            value: value,
          ),
          Text(
            title,
            style: AppStyles.medium12.copyWith(color: AppStyles.default_text),
          ),
        ],
      ),
    );
  }
}
