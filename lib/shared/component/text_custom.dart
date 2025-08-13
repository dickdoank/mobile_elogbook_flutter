import 'package:flutter/material.dart';

class TextCustom extends StatelessWidget {
  final String text;
  final double fontSize;
  final Color color;
  final FontWeight fontWeight;
  final TextAlign textAlign;
  final int? maxLines;
  final double? bottomSpacing;
  final bool softWrap;
  final TextOverflow? overflow;

  const TextCustom({
    Key? key,
    required this.text,
    this.fontSize = 12,
    this.color = Colors.black,
    this.fontWeight = FontWeight.normal,
    this.textAlign = TextAlign.start,
    this.maxLines = 1,
    this.bottomSpacing = 4,
    this.softWrap = true,
    this.overflow,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          text,
          softWrap: softWrap,
          maxLines: maxLines,
          textAlign: textAlign,
          style: TextStyle(
            fontSize: fontSize,
            color: color,
            fontWeight: fontWeight,
          ),
          overflow: overflow,
        ),
        SizedBox(height: bottomSpacing),
      ],
    );
  }
}
