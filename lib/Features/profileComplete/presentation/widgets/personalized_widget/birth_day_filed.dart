import 'package:bottom_picker/bottom_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/Features/profileComplete/presentation/manager/profile_complete_provider.dart';
import 'package:greenola/Features/profileComplete/presentation/widgets/personalized_widget/customize_text_form_filed.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';
import 'package:greenola/app/core/utils/helper/validator_methods.dart';
import 'package:greenola/generated/l10n.dart';
import 'package:intl/intl.dart';

class BirthDayFiled extends StatelessWidget {
  const BirthDayFiled({super.key, required this.provider});
  final ProfileCompleteProvider provider;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,

      children: [
        Text(
          "How young are you? ",
          style: AppStyles.medium16.copyWith(color: AppStyles.default_text),
        ),
        SizedBox(height: 16),
        CustomizeTextFormFiled(
          controller: provider.birthDayController,
          textFiledOnTap: () {
            _pickerBirthDayDate(context).show(context);
          },
          validator: ValidatorMethods.birthdayValidator,
          hintText: 'Birthday',
          readOnly: true,
          activePrefixIcon: true,
          activeSuffixIcon: true,
          suffixIcon: 'assets/auth_assets/Calendar Icon.png',
          prefixIcon: "assets/auth_assets/birthday_avatar.png",
        ),
      ],
    );
  }

  BottomPicker _pickerBirthDayDate(BuildContext context) {
    return BottomPicker.date(
      maxDateTime: DateTime(2090),
      minDateTime: DateTime(1900),
      onSubmit: (value) {
        provider.birthDayController.text = DateFormat(
          // 'dd-MM-yyyy',
          'yyyy-MM-dd',
        ).format(value);
      },
      // closeWidget: null,
      height: MediaQuery.of(context).size.height / 2,
      displayCloseIcon: false,
      pickerThemeData: CupertinoTextThemeData(
        dateTimePickerTextStyle: AppStyles.regular18.copyWith(fontSize: 20.sp),
      ),
      buttonStyle: BoxDecoration(
        color: AppStyles.primaryColor,
        borderRadius: BorderRadius.circular(16.r),
      ),
      dismissable: true,
      buttonWidth: (MediaQuery.of(context).size.width - 32),

      buttonPadding: 16,
      buttonContent: Center(
        child: Text(S.of(context).Confirm, style: AppStyles.medium16),
      ),
    );
  }
}
