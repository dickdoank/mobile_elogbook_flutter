import 'package:flutter/material.dart';

class TitleText extends StatelessWidget {
  final String text;
  final Color color;
  final double size;
  final FontWeight fontWeight;
  final Alignment alignment;
  const TitleText({
    super.key,
    required this.text,
    this.color = Colors.black,
    this.size = 20,
    this.fontWeight = FontWeight.w400,
    this.alignment = Alignment.centerLeft,
  });

  @override
  Widget build(BuildContext context) {
    return
      Align(
        alignment: alignment,
        child: Text(
          text,
          style: TextStyle(
            fontSize: 20,
            fontWeight: fontWeight,
            color: color,
          ),
        ),
      );
  }
}