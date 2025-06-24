import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SpacerCustom extends StatelessWidget {
  final double? height;

  const SpacerCustom({Key? key, this.height = 5}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: height!.h);
  }
}
