import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:graphic/graphic.dart' as graphic;
import 'package:skeletonizer/skeletonizer.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/period_tab_bar.dart';

/// Widget for displaying a data-driven graphic bar chart.
class GraphicBarChart extends StatelessWidget {
  final List<Map<String, dynamic>> data;
  final String xKey;
  final String yKey;
  final Color barColor;
  final double labelFontSize;
  final double barWidth;

  const GraphicBarChart({
    super.key,
    required this.data,
    required this.xKey,
    required this.yKey,
    this.barColor = const Color(0xFF1976D2),
    this.labelFontSize = 12,
    this.barWidth = 30,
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
          size: graphic.SizeEncode(value: barWidth),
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
  final double barWidth;
  final bool isLoading;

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
        {'tab': 'THU', 'value': 2},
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
    this.barWidth = 40,
    this.isLoading = false,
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
                child:
                    isLoading
                        ? Skeletonizer(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: List.generate(
                              5,
                              (index) => Skeleton.leaf(
                                child: Container(
                                  width: barWidth,
                                  height: 80.0 + (index % 3) * 30.0,
                                  decoration: BoxDecoration(
                                    color: Colors.grey[300],
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        )
                        : GraphicBarChart(
                          data: data,
                          xKey: 'x',
                          yKey: 'y',
                          barWidth: barWidth,
                        ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
