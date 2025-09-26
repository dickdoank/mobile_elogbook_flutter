import 'package:flutter/material.dart';
import 'package:graphic/graphic.dart' as graphic;
import 'package:skeletonizer/skeletonizer.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/period_tab_bar.dart';

class GraphicBarChartKonsulen extends StatelessWidget {
  final List<Map<String, dynamic>> data;
  final String xKey;
  final String yKey;
  final String period;
  final Color barColor;
  final double labelFontSize;
  final double barWidth;

  const GraphicBarChartKonsulen({
    super.key,
    required this.data,
    required this.xKey,
    required this.yKey,
    required this.period,
    this.barColor = const Color(0xFF1976D2),
    this.labelFontSize = 12,
    this.barWidth = 30,
  });

  int _monthIndex(dynamic x) {
    if (x == null) return -1;
    final s = x.toString().trim();

    final n = int.tryParse(s);
    if (n != null && n >= 1 && n <= 12) return n - 1;

    const names = [
      ['jan', 'january'],
      ['feb', 'february'],
      ['mar', 'march'],
      ['apr', 'april'],
      ['may'],
      ['jun', 'june'],
      ['jul', 'july'],
      ['aug', 'august'],
      ['sep', 'september'],
      ['oct', 'october'],
      ['nov', 'november'],
      ['dec', 'december'],
    ];
    final lower = s.toLowerCase();
    for (var i = 0; i < names.length; i++) {
      if (names[i].any((alt) => lower == alt)) return i;
    }
    return -1;
  }

  String _monthShortLabel(dynamic x) {
    const short = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final idx = _monthIndex(x);
    if (idx >= 0) return short[idx];
    return x?.toString() ?? '-';
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> safeData =
        data
            .where((m) => m[xKey] != null && m[yKey] is num)
            .map(
              (m) => <String, dynamic>{
                xKey: m[xKey].toString(),
                yKey: m[yKey] as num,
              },
            )
            .toList();

    if (safeData.isEmpty) {
      safeData.add({xKey: '-', yKey: 0});
    }

    List<Map<String, dynamic>> sorted = List.of(safeData);
    final isYear = period.toLowerCase() == 'year';
    if (isYear) {
      final allMonthy = sorted.every((e) => _monthIndex(e[xKey]) >= 0);
      if (allMonthy) {
        sorted.sort(
          (a, b) => _monthIndex(a[xKey]).compareTo(_monthIndex(b[xKey])),
        );
      }
    }

    final List<Map<String, dynamic>> displayData =
        sorted
            .map(
              (m) => <String, dynamic>{
                xKey: isYear ? _monthShortLabel(m[xKey]) : m[xKey],
                yKey: m[yKey],
              },
            )
            .toList();

    num maxY = 0;
    for (final m in displayData) {
      final v = (m[yKey] as num?) ?? 0;
      if (v > maxY) maxY = v;
    }
    final int maxYInt = maxY.ceil().clamp(1, 100000);
    final int tickCount = (maxYInt + 1).clamp(2, 12);

    return graphic.Chart(
      data: displayData,
      variables: {
        xKey: graphic.Variable(accessor: (Map map) => map[xKey] as String),
        yKey: graphic.Variable(
          accessor: (Map map) => map[yKey] as num,
          scale: graphic.LinearScale(
            min: 0,
            max: maxYInt.toDouble(),
            tickCount: tickCount,
            formatter: (num v) => v.toInt().toString(),
          ),
        ),
      },
      marks: [
        graphic.IntervalMark(
          position: graphic.Varset(xKey) * graphic.Varset(yKey),
          color: graphic.ColorEncode(value: barColor),
          size: graphic.SizeEncode(value: barWidth),
          label: graphic.LabelEncode(
            encoder:
                (tuple) => graphic.Label(
                  ((tuple[yKey] ?? 0) as num).toInt().toString(),
                  graphic.LabelStyle(
                    textStyle: TextStyle(
                      color: Colors.white,
                      fontSize: labelFontSize,
                    ),
                  ),
                ),
          ),
          transition: graphic.Transition(
            duration: Duration(milliseconds: 800),
            curve: Curves.easeOutBack,
          ),
          entrance: {graphic.MarkEntrance.y},
          elevation: graphic.ElevationEncode(value: 5),
        ),
      ],

      axes: [graphic.Defaults.horizontalAxis, graphic.Defaults.verticalAxis],
      coord: graphic.RectCoord(),
    );
  }
}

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
    this.dataByPeriod = const {},
    this.barWidth = 40,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> raw =
        dataByPeriod[selectedPeriod] ?? const <Map<String, dynamic>>[];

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
                        : GraphicBarChartKonsulen(
                          data: raw,
                          xKey: 'x',
                          yKey: 'y',
                          period: selectedPeriod,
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

// import 'package:flutter/material.dart';
// import 'package:graphic/graphic.dart' as graphic;
// import 'package:skeletonizer/skeletonizer.dart';
// import 'package:urolog/features/ppds/home/presentation/widgets/period_tab_bar.dart';

// /// Widget for displaying a data-driven graphic bar chart.
// class GraphicBarChartKonsul extends StatelessWidget {
//   final List<Map<String, dynamic>> data;
//   final String xKey;
//   final String yKey;
//   final String period;
//   final Color barColor;
//   final double labelFontSize;
//   final double barWidth;

//   const GraphicBarChartKonsul({
//     super.key,
//     required this.data,
//     required this.xKey,
//     required this.yKey,
//     required this.period,
//     this.barColor = const Color(0xFF1976D2),
//     this.labelFontSize = 12,
//     this.barWidth = 30,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return graphic.Chart(
//       data: data,
//       variables: {
//         xKey: graphic.Variable(accessor: (Map map) => map[xKey] as String),
//         yKey: graphic.Variable(accessor: (Map map) => map[yKey] as num),
//       },
//       marks: [
//         graphic.IntervalMark(
//           position: graphic.Varset(xKey) * graphic.Varset(yKey),
//           color: graphic.ColorEncode(value: barColor),
//           size: graphic.SizeEncode(value: barWidth),
//           label: graphic.LabelEncode(
//             encoder:
//                 (tuple) => graphic.Label(
//                   tuple[yKey].toString(),
//                   graphic.LabelStyle(
//                     textStyle: TextStyle(
//                       color: Colors.white,
//                       fontSize: labelFontSize,
//                     ),
//                   ),
//                 ),
//           ),
//           transition: graphic.Transition(
//             duration: const Duration(seconds: 1),
//             curve: Curves.elasticOut,
//           ),
//           entrance: {graphic.MarkEntrance.y},
//           elevation: graphic.ElevationEncode(value: 5),
//         ),
//       ],
//       transforms: [
//         graphic.Sort(compare: (tuple1, tuple2) => tuple1[yKey] - tuple2[yKey]),
//       ],

//       axes: [graphic.Defaults.horizontalAxis, graphic.Defaults.verticalAxis],
//       coord: graphic.RectCoord(),
//     );
//   }
// }

// /// Section widget that combines period picker and bar chart (uses the above).
// class GraphicBarSection extends StatelessWidget {
//   final String selectedPeriod;
//   final ValueChanged<String> onPeriodChanged;
//   final Map<String, List<Map<String, dynamic>>> dataByPeriod;
//   final List<String> periods;
//   final double barWidth;
//   final bool isLoading;

//   const GraphicBarSection({
//     super.key,
//     required this.selectedPeriod,
//     required this.onPeriodChanged,
//     this.periods = const ['Week', 'Month', 'Year'],
//     this.dataByPeriod = const {},
//     this.barWidth = 40,
//     this.isLoading = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final data = dataByPeriod[selectedPeriod] ?? [];

//     return Card(
//       color: Colors.white,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.only(
//           bottomLeft: Radius.circular(14),
//           bottomRight: Radius.circular(14),
//           topRight: Radius.circular(14),
//         ),
//         side: BorderSide(color: Color(0xEEEEEEFF), width: 1),
//       ),
//       elevation: 0,
//       margin: EdgeInsets.zero,
//       child: SizedBox(
//         height: 250,
//         child: Column(
//           children: [
//             Padding(
//               padding: const EdgeInsets.only(top: 8, left: 16, right: 16),
//               child: PeriodTabBar(
//                 periods: periods,
//                 selectedPeriod: selectedPeriod,
//                 onPeriodChanged: onPeriodChanged,
//               ),
//             ),
//             Expanded(
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child:
//                     isLoading
//                         ? Skeletonizer(
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                             crossAxisAlignment: CrossAxisAlignment.end,
//                             children: List.generate(
//                               5,
//                               (index) => Skeleton.leaf(
//                                 child: Container(
//                                   width: barWidth,
//                                   height: 80.0 + (index % 3) * 30.0,
//                                   decoration: BoxDecoration(
//                                     color: Colors.grey[300],
//                                     borderRadius: BorderRadius.circular(6),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         )
//                         : GraphicBarChartKonsul(
//                           data: data,
//                           xKey: 'x',
//                           yKey: 'y',
//                           period: selectedPeriod,
//                           barWidth: barWidth,
//                         ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
