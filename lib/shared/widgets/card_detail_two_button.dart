import 'package:flutter/material.dart';

class CardDetailTwoButton extends StatelessWidget {
  final List<String> leftTexts;
  // Button customization
  final int buttonCount; // 1 or 2
  final IconData button1Icon;
  final IconData? button2Icon;
  final Color button1Color;
  final Color? button2Color;
  final VoidCallback? onButton1Tap;
  final VoidCallback? onButton2Tap;
  final bool showButton2;

  const CardDetailTwoButton({
    super.key,
    required this.leftTexts,
    this.buttonCount = 2,
    this.button1Icon = Icons.check_circle,
    this.button2Icon = Icons.close,
    this.button1Color = Colors.green,
    this.button2Color = Colors.red,
    this.onButton1Tap,
    this.onButton2Tap,
    this.showButton2 = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 1,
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
            // Action buttons
            if (buttonCount == 2) ...[
              if (showButton2)
                Expanded(
                  flex: 1,
                  child: Center(
                    child: IconButton(
                      icon: Icon(button2Icon, color: button2Color),
                      onPressed: onButton2Tap,
                      tooltip: 'Button 2',
                    ),
                  ),
                ),
              Expanded(
                flex: showButton2 ? 1 : 2,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: IconButton(
                    icon: Icon(button1Icon, color: button1Color),
                    onPressed: onButton1Tap,
                    tooltip: 'Button 1',
                  ),
                ),
              ),
            ] else ...[
              Expanded(
                flex: 2,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: IconButton(
                    icon: Icon(button1Icon, color: button1Color),
                    onPressed: onButton1Tap,
                    tooltip: 'Button 1',
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
