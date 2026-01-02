import 'package:flutter/material.dart';
import 'package:greenola/Features/auth/presentation/widgets/customize_loding_indicator.dart';
import 'package:greenola/Features/profileComplete/presentation/manager/profile_complete_provider.dart';
import 'package:greenola/app/widgets/primary_button.dart';
import 'package:provider/provider.dart';

class AllergensButton extends StatelessWidget {
  const AllergensButton({super.key, this.onTap});
  final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return Selector2<
      ProfileCompleteProvider,
      ProfileCompleteProvider,
      ({bool activeButton, bool isLoading})
    >(
      selector: (_, active, loading) => (
        activeButton: active.activeButton(),
        isLoading: loading.allegrensIsLoading,
      ),
      builder: (context, value, child) => value.isLoading
          ? CustomizeLodingIndicator()
          : SizedBox(
              width: double.infinity,
              child: CustomizePrimaryButton(
                verticalPadding: 16,
                title: 'Done!',
                isactive: value.activeButton,
                onPressed: onTap,
              ),
            ),
    );
  }
}
