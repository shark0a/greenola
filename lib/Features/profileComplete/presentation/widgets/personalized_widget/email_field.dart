import 'package:flutter/cupertino.dart';
import 'package:greenola/Features/profileComplete/presentation/manager/profile_complete_provider.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/personalized_widget/customize_text_form_filed.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';
import 'package:greenola/app/core/utils/helper/validator_methods.dart';

class EmailField extends StatelessWidget {
  const EmailField({super.key, required this.provider});
  final ProfileCompleteProvider provider;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,

      children: [
        Text(
          "Your email Address",
          style: AppStyles.medium16.copyWith(color: AppStyles.default_text),
        ),
        SizedBox(height: 16),
        CustomizeTextFormFiled(
          controller: provider.emailController,
          validator: ValidatorMethods.emailValidator,
          hintText: 'example.gmail.com',
          readOnly: false,
          activePrefixIcon: true,
          activeSuffixIcon: false,
          prefixIcon: "assets/auth_assets/email_avatar.png",
        ),
      ],
    );
  }
}
