import 'package:flutter/material.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';

class CustomizeSubContainer extends StatelessWidget {
  const CustomizeSubContainer({
    super.key,
    this.bGColor,
    required this.imageUrl,
  });
  final Color? bGColor;
  final String imageUrl;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: ShapeDecoration(
        color: bGColor ?? AppStyles.PREFIX_CONTAINER_SOCEND_COLOR,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Image.asset(imageUrl),
    );
  }
}
