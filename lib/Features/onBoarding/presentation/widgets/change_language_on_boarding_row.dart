import 'package:flutter/material.dart';
import 'package:greenola/Features/onBoarding/presentation/widgets/customize_transparent_container.dart';
import 'package:greenola/app/core/Provider/app_serttings_provider.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';
import 'package:greenola/generated/l10n.dart';
import 'package:provider/provider.dart';

class ChangeLanguageOnBoardingRow extends StatelessWidget {
  const ChangeLanguageOnBoardingRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Image.asset('assets/on_boarding/on_boarding_logo.png'),
        CustomizeTransparentContainer(
          onTap: () {
            context.watch<AppSerttingsProvider>().toggleLocale();
          },
          child: _changeLanguageRow(langType: S.of(context).langType),
        ),
      ],
    );
  }

  Row _changeLanguageRow({required String langType}) {
    return Row(
      children: [
        Text(langType, style: AppStyles.medium14),
        const SizedBox(width: 8),
        Image.asset("assets/on_boarding/global_lang_icon.png"),
      ],
    );
  }
}
