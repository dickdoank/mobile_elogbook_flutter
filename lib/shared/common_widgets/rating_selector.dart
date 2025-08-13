import 'package:flutter/material.dart';
import 'package:urolog/gen/colors.gen.dart';

class RatingSelector extends StatefulWidget {
  final int min;
  final int max;
  final int initialValue;
  final ValueChanged<int> onChanged;
  final bool enabled;

  const RatingSelector({
    super.key,
    this.min = 1,
    this.max = 10,
    this.initialValue = 0,
    required this.onChanged,
    this.enabled = true,
  });

  @override
  State<RatingSelector> createState() => _RatingSelectorState();
}

class _RatingSelectorState extends State<RatingSelector> {
  late int _currentValue;

  @override
  void initState() {
    super.initState();
    _currentValue = widget.initialValue;
  }

  void _updateValue(int value) {
    if (value >= widget.min && value <= widget.max) {
      setState(() => _currentValue = value);
      widget.onChanged(_currentValue);
    }
  }

  Widget _buildNumber(BuildContext context, int value) {
    final isFilled = value <= _currentValue;
    final double width =
        (MediaQuery.of(context).size.width / widget.max) - (74 / widget.max);

    return GestureDetector(
      onTap: widget.enabled ? () => _updateValue(value) : null,
      child: Container(
        width: width,
        height: width * 1.5,
        alignment: Alignment.center,
        margin: const EdgeInsets.symmetric(horizontal: 2),
        decoration: BoxDecoration(
          color:
              isFilled
                  ? AppColors
                      .cardRadioUnSelect // use highlighted color
                  : AppColors.textInputFill, // use normal color
          border: Border.all(color: AppColors.textInputBorder),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          '$value',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 12,
            color: isFilled ? Colors.black : Colors.black54,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragUpdate:
          widget.enabled
              ? (details) {
                // Calculate drag value based on local position
                RenderBox box = context.findRenderObject() as RenderBox;
                double localX = box.globalToLocal(details.globalPosition).dx;
                int index =
                    ((localX / box.size.width) * (widget.max - widget.min + 1))
                        .floor() +
                    widget.min;
                _updateValue(index);
              }
              : null,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                widget.max - widget.min + 1,
                (index) => _buildNumber(context, widget.min + index),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [Text("Low"), Text("Medium"), Text("High")],
          ),
        ],
      ),
    );
  }
}
