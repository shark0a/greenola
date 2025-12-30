import 'package:flutter/material.dart';

class CustomizeBackGroundContainer extends StatelessWidget {
  const CustomizeBackGroundContainer({
    super.key,
    required this.child,
    required this.backgroundImageUrl,
  });

  final Widget child;
  final String backgroundImageUrl;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset(
            backgroundImageUrl,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        child,
      ],
    );
  }
}
