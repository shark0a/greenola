import 'package:flutter/material.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          "This Page Under The build ",
          style: AppStyles.regular18Bold,
        ),
      ),
    );
  }
}
