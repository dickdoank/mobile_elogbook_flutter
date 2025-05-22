import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTitleFormText extends StatelessWidget {
  final String text;
  final double topSpacing;
  final double bottomSpacing;
  final double fontSize;
  final FontWeight? fontWeight;
  final TextStyle? style;

  const CustomTitleFormText({
    Key? key,
    required this.text,
    this.topSpacing = 16,
    this.bottomSpacing = 4,
    this.fontSize = 14,
    this.fontWeight = FontWeight.bold,
    this.style,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: topSpacing.h),
        Text(
          text,
          style: style ?? TextStyle(fontWeight: fontWeight, fontSize: fontSize),
        ),
        SizedBox(height: bottomSpacing.h),
      ],
    );
  }
}
