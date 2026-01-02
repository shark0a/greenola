import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greenola/app/core/utils/helper/app_styles.dart';

class CustomizeAllergensItemsContainer extends StatelessWidget {
  const CustomizeAllergensItemsContainer({
    super.key,
    required this.imageUrl,
    required this.title,
    this.bgColor,
  });
  final String imageUrl;
  final String title;
  final Color? bgColor;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      decoration: ShapeDecoration(
        color: bgColor ?? AppStyles.Used_Foreground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(80),

          side: BorderSide(
            color: bgColor != null
                ? AppStyles.primaryColor
                : Colors.transparent,
          ),
        ),
      ),

      child: Row(
        mainAxisSize: MainAxisSize.min,

        children: [
          CachedNetworkImage(
            imageUrl: imageUrl,
            errorWidget: (context, url, error) {
              return Icon(Icons.error_outline);
            },
          ),
          // Text(
          //   imageUrl,
          //   style: AppStyles.medium14.copyWith(color: AppStyles.default_text),
          // ),
          SizedBox(width: 8.w),
          Text(
            title,
            style: AppStyles.medium14.copyWith(color: AppStyles.default_text),
          ),
        ],
      ),
    );
  }
}
