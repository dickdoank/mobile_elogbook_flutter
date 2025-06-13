import 'package:flutter/material.dart';

class CardDetail extends StatelessWidget {
  final List<String> leftTexts;
  final VoidCallback? onClose;
  final VoidCallback? onCheck;

  const CardDetail({
    Key? key,
    required this.leftTexts,
    this.onClose,
    this.onCheck,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Left: 3 texts in descending order
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  leftTexts.length,
                  (i) => Padding(
                    padding: EdgeInsets.only(
                      bottom: i < leftTexts.length - 1 ? 4 : 0,
                    ),
                    child: Text(
                      leftTexts[i],
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            // Center: Close button
            Expanded(
              flex: 1,
              child: Center(
                child: IconButton(
                  icon: Icon(Icons.close, color: Colors.red),
                  onPressed: onClose,
                  tooltip: 'Close',
                ),
              ),
            ),
            // Right: Check button
            Expanded(
              flex: 1,
              child: Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                  icon: Icon(Icons.check_circle, color: Colors.green),
                  onPressed: onCheck,
                  tooltip: 'Check',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
