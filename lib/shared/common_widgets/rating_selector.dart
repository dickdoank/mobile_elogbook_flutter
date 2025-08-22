import 'package:flutter/material.dart';
import 'package:urolog/gen/colors.gen.dart';

class RatingSelector extends StatefulWidget {
  final int min;
  final int max;
  final int initialValue; // 0 = belum pilih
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
    _currentValue = widget.initialValue.clamp(0, widget.max);
  }

  // Sinkron kalau parent ubah initialValue/min/max
  @override
  void didUpdateWidget(covariant RatingSelector oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialValue != widget.initialValue ||
        oldWidget.min != widget.min ||
        oldWidget.max != widget.max) {
      _currentValue = widget.initialValue.clamp(0, widget.max);
    }
  }

  void _updateValue(int value) {
    if (!widget.enabled) return;
    // Clamp agar tetap di rentang [min..max]
    final clamped = value.clamp(widget.min, widget.max);
    if (_currentValue != clamped) {
      setState(() => _currentValue = clamped);
      widget.onChanged(_currentValue);
    }
  }

  Widget _buildNumber(BuildContext context, int value) {
    final bool isSelected = value == _currentValue; // <<— cuma 1 yang aktif
    final double width =
        (MediaQuery.of(context).size.width / widget.max) - (74 / widget.max);

    return GestureDetector(
      onTap: widget.enabled ? () => _updateValue(value) : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        width: width,
        height: width * 1.5,
        alignment: Alignment.center,
        margin: const EdgeInsets.symmetric(horizontal: 2),
        decoration: BoxDecoration(
          color:
              isSelected
                  ? AppColors.cardRadioUnSelect
                  : AppColors.textInputFill,
          border: Border.all(
            color: isSelected ? AppColors.c0C89BF : AppColors.textInputBorder,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          '$value',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 12,
            color: isSelected ? Colors.black : Colors.black54,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final count = (widget.max - widget.min + 1).clamp(0, 1000);
    return GestureDetector(
      onHorizontalDragUpdate:
          widget.enabled
              ? (details) {
                final box = context.findRenderObject() as RenderBox;
                final localX = box.globalToLocal(details.globalPosition).dx;
                final w = box.size.width;
                if (w <= 0) return;
                int index = ((localX / w) * count).floor() + widget.min;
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
                count,
                (i) => _buildNumber(context, widget.min + i),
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
