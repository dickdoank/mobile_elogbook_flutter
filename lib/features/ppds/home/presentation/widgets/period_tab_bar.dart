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
      width: width ?? 165,
      height: height ?? 40,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(50),
      ),
      padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children:
            periods.map((period) {
              final isSelected = period == selectedPeriod;
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 1.0),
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
              );
            }).toList(),
      ),
    );
  }
}

/// Widget for displaying a data-driven graphic bar chart.
class GraphicBarChart extends StatelessWidget {
  final List<Map<String, dynamic>> data;
  final String xKey;
  final String yKey;
  final Color barColor;
  final double labelFontSize;

  const GraphicBarChart({
    super.key,
    required this.data,
    required this.xKey,
    required this.yKey,
    this.barColor = const Color(0xFF1976D2),
    this.labelFontSize = 12,
  });

  @override
  Widget build(BuildContext context) {
    return graphic.Chart(
      data: data,
      variables: {
        xKey: graphic.Variable(accessor: (Map map) => map[xKey] as String),
        yKey: graphic.Variable(accessor: (Map map) => map[yKey] as num),
      },
      marks: [
        graphic.IntervalMark(
          position: graphic.Varset(xKey) * graphic.Varset(yKey),
          color: graphic.ColorEncode(value: barColor),
          label: graphic.LabelEncode(
            encoder:
                (tuple) => graphic.Label(
                  tuple[yKey].toString(),
                  graphic.LabelStyle(
                    textStyle: TextStyle(
                      color: Colors.white,
                      fontSize: labelFontSize,
                    ),
                  ),
                ),
          ),
          transition: graphic.Transition(
            duration: const Duration(seconds: 1),
            curve: Curves.elasticOut,
          ),
          entrance: {graphic.MarkEntrance.y},
          elevation: graphic.ElevationEncode(value: 5),
        ),
      ],
      transforms: [
        graphic.Sort(compare: (tuple1, tuple2) => tuple1[yKey] - tuple2[yKey]),
      ],
      axes: [graphic.Defaults.horizontalAxis, graphic.Defaults.verticalAxis],
      coord: graphic.RectCoord(),
    );
  }
}

/// Section widget that combines period picker and bar chart (uses the above).
class GraphicBarSection extends StatelessWidget {
  final String selectedPeriod;
  final ValueChanged<String> onPeriodChanged;
  final Map<String, List<Map<String, dynamic>>> dataByPeriod;
  final List<String> periods;

  const GraphicBarSection({
    super.key,
    required this.selectedPeriod,
    required this.onPeriodChanged,
    this.periods = const ['Week', 'Month', 'Year'],
    this.dataByPeriod = const {
      'Week': [
        {'tab': 'MON', 'value': 12},
        {'tab': 'TUE', 'value': 8},
        {'tab': 'WED', 'value': 15},
        {'tab': 'THU', 'value': 6},
      ],
      'Month': [
        {'tab': 'January', 'value': 120},
        {'tab': 'February', 'value': 80},
        {'tab': 'March', 'value': 100},
        {'tab': 'April', 'value': 60},
      ],
      'Year': [
        {'tab': '2025', 'value': 100},
        {'tab': '2024', 'value': 0},
        {'tab': '2023', 'value': 0},
        {'tab': '2022', 'value': 0},
      ],
    },
  });

  @override
  Widget build(BuildContext context) {
    final data = dataByPeriod[selectedPeriod] ?? [];

    return Card(
      color: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(14),
          bottomRight: Radius.circular(14),
          topRight: Radius.circular(14),
        ),
        side: BorderSide(color: Color(0xEEEEEEFF), width: 1),
      ),
      elevation: 0,
      margin: EdgeInsets.zero,
      child: SizedBox(
        height: 250,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 8, left: 16, right: 16),
              child: PeriodTabBar(
                periods: periods,
                selectedPeriod: selectedPeriod,
                onPeriodChanged: onPeriodChanged,
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: GraphicBarChart(data: data, xKey: 'tab', yKey: 'value'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
