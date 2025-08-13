import 'package:flutter/material.dart';
import 'package:graphic/graphic.dart' as graphic;

/// Widget for period tab bar selection (Week, Month, Year, etc)
class PeriodTabBar extends StatelessWidget {
  final List<String> periods;
  final String selectedPeriod;
  final ValueChanged<String> onPeriodChanged;
  final double? width;
  final double? height;

  const PeriodTabBar({
    super.key,
    required this.periods,
    required this.selectedPeriod,
    required this.onPeriodChanged,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? 188,
      height: height ?? 40,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(50),
      ),
      padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 2),
      child: Row(
        children:
            periods.map((period) {
              final isSelected = period == selectedPeriod;
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minWidth: 20,
                  ), // Set min width for each tab
                  child: ChoiceChip(
                    label: Text(period),
                    selected: isSelected,
                    onSelected: (_) => onPeriodChanged(period),
                    selectedColor: Colors.white,
                    backgroundColor: Colors.grey[200],
                    labelStyle: TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.bold,
                      fontSize: 10,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                ),
              );
            }).toList(),
      ),
    );
  }
}
