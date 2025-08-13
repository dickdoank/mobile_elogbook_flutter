import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LogoRow extends StatelessWidget {
  final String imagePath;
  final double spacing;
  final double imageHeight;
  final CrossAxisAlignment crossAxisAlignment;

  const LogoRow({
    Key? key,
    required this.imagePath,
    this.spacing = 10,
    this.imageHeight = 20,
    this.crossAxisAlignment = CrossAxisAlignment.start,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: spacing.w),
        Image.asset(imagePath, height: imageHeight.h, fit: BoxFit.contain),
      ],
    );
  }
}
