import 'package:flutter/material.dart';
import 'package:graphic/graphic.dart' as graphic;
import 'package:skeletonizer/skeletonizer.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/period_tab_bar.dart';

/// Bar chart yang tahan banting:
/// - Tidak crash saat data kosong / null / type mismatch
/// - Selalu fallback minimal 1 bar {'x':'-', 'y':0}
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
    // Sanitize & fallback supaya encoder position tidak pernah null.
    final List<Map<String, dynamic>> safeData =
        data
            .where((m) => m[xKey] is String && m[yKey] is num)
            .map(
              (m) => <String, dynamic>{
                xKey: m[xKey] as String,
                yKey: m[yKey] as num,
              },
            )
            .toList();

    if (safeData.isEmpty) {
      safeData.add({xKey: '-', yKey: 0});
    }

    // === Atur skala Y agar bulat dan step = 1 ===
    num maxY = 0;
    for (final m in safeData) {
      final v = (m[yKey] as num?) ?? 0;
      if (v > maxY) maxY = v;
    }
    // minimal 1, dan bulat ke atas
    final int maxYInt = maxY.ceil().clamp(1, 100000);
    // tick 0..maxYInt → step 1
    final int tickCount = maxYInt + 1;

    return graphic.Chart(
      data: safeData,
      variables: {
        xKey: graphic.Variable(accessor: (Map map) => map[xKey] as String),
        yKey: graphic.Variable(
          accessor: (Map map) => map[yKey] as num,
          scale: graphic.LinearScale(
            min: 0,
            max: maxYInt.toDouble(),
            tickCount: tickCount, // tick tiap 1 satuan
            formatter: (num v) => v.toInt().toString(), // hilangkan ".0"
          ),
        ),
      },
      marks: [
        graphic.IntervalMark(
          // Wajib ada: kalau null, library akan lempar error PositionEncoder.
          position: graphic.Varset(xKey) * graphic.Varset(yKey),
          color: graphic.ColorEncode(value: barColor),
          size: graphic.SizeEncode(value: barWidth),
          label: graphic.LabelEncode(
            encoder:
                (tuple) => graphic.Label(
                  ((tuple[yKey] ?? 0) as num).toInt().toString(), // label bulat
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
      transforms: [
        graphic.Sort(
          compare: (a, b) => (a[yKey] as num).compareTo(b[yKey] as num),
        ),
      ],
      axes: [
        graphic.Defaults.horizontalAxis,
        graphic.Defaults.verticalAxis, // label sudah diformat via scale
      ],
      coord: graphic.RectCoord(),
    );
  }
}

/// Section chart + period picker.
/// Aman untuk kondisi loading & data kosong.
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
    // Ambil data periode aktif (boleh kosong), nanti GraphicBarChart yang fallback.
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
                        : GraphicBarChart(
                          data: raw, // boleh kosong; akan di-fallback di dalam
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
