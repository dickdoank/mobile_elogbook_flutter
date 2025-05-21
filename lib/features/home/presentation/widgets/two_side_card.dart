import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TwoSideBySideCards extends StatelessWidget {
  final String leftCardText;
  final String rightCardText;

  const TwoSideBySideCards({
    required this.leftCardText,
    required this.rightCardText,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Card(
            color: const Color(0xFFFFF8E1),
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: SizedBox(
              height: 70,
              child: Center(
                child: Text(
                  leftCardText,
                  style: const TextStyle(color: Color(0xFF084287)),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Card(
            color: const Color(0xFFE1FFF8),
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: SizedBox(
              height: 70,
              child: Center(
                child: Text(
                  rightCardText,
                  style: const TextStyle(color: Color(0xFF084287)),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
