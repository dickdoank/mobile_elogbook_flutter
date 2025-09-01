// lib/features/ppds/dashboard_detail_card/presentation/view/dashboard_detail_card_screen.dart
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:graphic/graphic.dart';
import 'package:provider/provider.dart';
import 'package:urolog/features/konsulen/dashboard_detail_card_konsulen/presentation/detail_view_model/dashboard_detail_view_model_konsulen.dart';
import 'package:urolog/features/ppds/dashboard_detail_card/presentation/detail_view_model/detail_view_model.dart';
import 'package:urolog/shared/widgets/custom_app_bar.dart';

Map<String, Color> getGroupColorMap(
  List<Map<String, dynamic>> chartData,
  List<Color> palette,
) {
  final groups = <String>{};
  for (final row in chartData) {
    groups.add(row['group'] as String);
  }
  final groupList = groups.toList()..sort();
  final Map<String, Color> groupColorMap = {};
  for (int i = 0; i < groupList.length; i++) {
    groupColorMap[groupList[i]] = palette[i % palette.length];
  }
  return groupColorMap;
}

class DashboardDetailCardScreenKonsulen extends StatefulWidget {
  final int setupId;
  const DashboardDetailCardScreenKonsulen({super.key, required this.setupId});

  @override
  State<DashboardDetailCardScreenKonsulen> createState() =>
      _DashboardDetailCardScreenState();
}

class _DashboardDetailCardScreenState extends State<DashboardDetailCardScreenKonsulen> {
  String? selectedProcedure;
  static const double kChartPixelPerProcedure = 60;

  @override
  void initState() {
    super.initState();
    // Panggil API detail card
    Future.microtask(() {
      final vm = context.read<DashboardDetailCardViewModelKonsulen>();
      vm.fetchDashboardCardDetail(widget.setupId);
    });
  }

  // Semua procedure unik dari rows
  List<String> _allProcedures(List<Map<String, dynamic>> rows) {
    final procedures = {for (var item in rows) item['procedure'] as String};
    final procList = procedures.toList()..sort();
    return procList;
  }

  // Filter berdasar selectedProcedure
  List<Map<String, dynamic>> _filteredRows(List<Map<String, dynamic>> rows) {
    if (selectedProcedure == null) return rows;
    return rows.where((e) => e['procedure'] == selectedProcedure).toList();
  }

  // Width chart dinamis
  double _chartWidth(List<Map<String, dynamic>> rows) {
    final procs = {for (var item in rows) item['procedure'] as String};
    return (procs.length * kChartPixelPerProcedure).toDouble().clamp(350, 2000);
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<DashboardDetailCardViewModelKonsulen>();

    // === PENTING: pakai rows dari VM ===
    final rows = vm.chartRows;
    final filtered = _filteredRows(rows);

    final palette = Defaults.colors10;
    final groupColorMap = getGroupColorMap(filtered, palette);

    final yMin = _findYMinSafe(filtered);
    final yMax = _findYMaxSafe(filtered);
    final allProcedures = _allProcedures(rows);
    final safeColors =
        groupColorMap.values.isEmpty
            ? [Colors.blue, Colors.red]
            : (groupColorMap.values.length == 1
                ? [groupColorMap.values.first, groupColorMap.values.first]
                : groupColorMap.values.toList());

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Dashboard Detail',
        onBackPressed: () => Navigator.of(context).pop(),
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child:
            vm.isLoading
                ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: CircularProgressIndicator(),
                  ),
                )
                : (rows.isEmpty
                    ? const Center(
                      child: Padding(
                        padding: EdgeInsets.all(24),
                        child: Text('Tidak ada data untuk ditampilkan'),
                      ),
                    )
                    : Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 0.h,
                      ),
                      // =======================
                      // Tidak ada SingleChildScrollView di sini
                      // =======================
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          // Kartu chart (bagian atas: statis)
                          Card(
                            child: Center(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  // Header chart (info + title + filter)
                                  Container(
                                    padding: const EdgeInsets.fromLTRB(
                                      0,
                                      0,
                                      10,
                                      0,
                                    ),
                                    child: Row(
                                      children: [
                                        IconButton(
                                          icon: const Icon(
                                            Icons.info_outline,
                                            color: Colors.blueAccent,
                                            size: 20,
                                          ),
                                          onPressed: () {
                                            showDialog(
                                              context: context,
                                              builder:
                                                  (context) => AlertDialog(
                                                    title: const Text(
                                                      'Informasi Grafik',
                                                    ),
                                                    content: const Text(
                                                      'Grafik menampilkan total poin/angka per prosedur '
                                                      'berdasarkan kelompok (dataset).',
                                                    ),
                                                    actions: [
                                                      TextButton(
                                                        onPressed:
                                                            () =>
                                                                Navigator.of(
                                                                  context,
                                                                ).pop(),
                                                        child: const Text(
                                                          "Close",
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                            );
                                          },
                                        ),
                                        const Expanded(
                                          child: Center(
                                            child: Text(
                                              'Grafik Tindakan',
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                        ),
                                        TextButton(
                                          style: TextButton.styleFrom(
                                            foregroundColor: Colors.black87,
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 12,
                                              vertical: 8,
                                            ),
                                            backgroundColor: Colors.grey[100],
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              side: const BorderSide(
                                                color: Color(0x22000000),
                                              ),
                                            ),
                                          ),
                                          onPressed: () async {
                                            final result = await showDialog<
                                              String?
                                            >(
                                              context: context,
                                              builder:
                                                  (context) => SimpleDialog(
                                                    title: const Text(
                                                      'Filter Prosedur',
                                                    ),
                                                    children: [
                                                      SimpleDialogOption(
                                                        child: Row(
                                                          children: [
                                                            Icon(
                                                              selectedProcedure ==
                                                                      null
                                                                  ? Icons
                                                                      .radio_button_checked
                                                                  : Icons
                                                                      .radio_button_unchecked,
                                                              color:
                                                                  selectedProcedure ==
                                                                          null
                                                                      ? Colors
                                                                          .blue
                                                                      : Colors
                                                                          .grey,
                                                              size: 20,
                                                            ),
                                                            const SizedBox(
                                                              width: 10,
                                                            ),
                                                            const Text('All'),
                                                          ],
                                                        ),
                                                        onPressed:
                                                            () => Navigator.of(
                                                              context,
                                                            ).pop(null),
                                                      ),
                                                      ...allProcedures.map(
                                                        (
                                                          proc,
                                                        ) => SimpleDialogOption(
                                                          child: Row(
                                                            children: [
                                                              Icon(
                                                                selectedProcedure ==
                                                                        proc
                                                                    ? Icons
                                                                        .radio_button_checked
                                                                    : Icons
                                                                        .radio_button_unchecked,
                                                                color:
                                                                    selectedProcedure ==
                                                                            proc
                                                                        ? Colors
                                                                            .blue
                                                                        : Colors
                                                                            .grey,
                                                                size: 20,
                                                              ),
                                                              const SizedBox(
                                                                width: 10,
                                                              ),
                                                              Text(proc),
                                                            ],
                                                          ),
                                                          onPressed:
                                                              () =>
                                                                  Navigator.of(
                                                                    context,
                                                                  ).pop(proc),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                            );
                                            setState(() {
                                              selectedProcedure = result;
                                            });
                                          },
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Text(
                                                selectedProcedure ?? 'All',
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 10,
                                                ),
                                              ),
                                              const SizedBox(width: 4),
                                              const Icon(
                                                Icons.filter_list,
                                                size: 10,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  // Chart (tetap bisa scroll horizontal)
                                  Container(
                                    margin: const EdgeInsets.only(
                                      top: 10,
                                      right: 10,
                                      bottom: 0,
                                    ),
                                    height: 220,
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        // Y axis custom (kiri)
                                        Container(
                                          width: 38,
                                          height: 180,
                                          alignment: Alignment.centerRight,
                                          child: CustomPaint(
                                            size: const Size(38, 180),
                                            painter: _YAxisPainter(
                                              min: yMin,
                                              max: yMax,
                                              nTicks: 6,
                                            ),
                                          ),
                                        ),
                                        // Chart scroll horizontal
                                        Expanded(
                                          child: SingleChildScrollView(
                                            scrollDirection: Axis.horizontal,
                                            child: SizedBox(
                                              width: _chartWidth(filtered),
                                              height: 200,
                                              child: Chart(
                                                data: filtered,
                                                variables: {
                                                  'procedure': Variable(
                                                    accessor:
                                                        (Map map) =>
                                                            map['procedure']
                                                                as String,
                                                    scale: OrdinalScale(
                                                      inflate: true,
                                                    ),
                                                  ),
                                                  'totalPoints': Variable(
                                                    accessor:
                                                        (Map map) =>
                                                            map['totalPoints']
                                                                as num,
                                                  ),
                                                  'group': Variable(
                                                    accessor:
                                                        (Map map) =>
                                                            map['group']
                                                                as String,
                                                  ),
                                                },
                                                coord: RectCoord(
                                                  horizontalRange: [0.01, 0.99],
                                                  verticalRange: [0, 1],
                                                ),
                                                marks: [
                                                  LineMark(
                                                    position:
                                                        Varset('procedure') *
                                                        Varset('totalPoints') /
                                                        Varset('group'),
                                                    shape: ShapeEncode(
                                                      value: BasicLineShape(
                                                        smooth: true,
                                                      ),
                                                    ),
                                                    size: SizeEncode(
                                                      value: 2.0,
                                                    ),
                                                    color: ColorEncode(
                                                      variable: 'group',
                                                      values: safeColors,
                                                    ),
                                                  ),
                                                  PointMark(
                                                    color: ColorEncode(
                                                      variable: 'group',
                                                      values: safeColors,
                                                    ),
                                                  ),
                                                ],
                                                axes: [Defaults.horizontalAxis],
                                                selections: {
                                                  'tooltipMouse':
                                                      PointSelection(
                                                        on: {GestureType.hover},
                                                        devices: {
                                                          PointerDeviceKind
                                                              .mouse,
                                                        },
                                                      ),
                                                  'groupMouse': PointSelection(
                                                    on: {GestureType.hover},
                                                    variable: 'group',
                                                    devices: {
                                                      PointerDeviceKind.mouse,
                                                    },
                                                  ),
                                                  'tooltipTouch': PointSelection(
                                                    on: {
                                                      GestureType.scaleUpdate,
                                                      GestureType.tapDown,
                                                      GestureType
                                                          .longPressMoveUpdate,
                                                    },
                                                    devices: {
                                                      PointerDeviceKind.touch,
                                                    },
                                                  ),
                                                  'groupTouch': PointSelection(
                                                    on: {
                                                      GestureType.scaleUpdate,
                                                      GestureType.tapDown,
                                                      GestureType
                                                          .longPressMoveUpdate,
                                                    },
                                                    variable: 'group',
                                                    devices: {
                                                      PointerDeviceKind.touch,
                                                    },
                                                  ),
                                                },
                                                tooltip: TooltipGuide(
                                                  selections: {
                                                    'tooltipTouch',
                                                    'tooltipMouse',
                                                  },
                                                  followPointer: [true, true],
                                                  align: Alignment.topLeft,
                                                  mark: 0,
                                                  variables: [
                                                    'procedure',
                                                    'group',
                                                    'totalPoints',
                                                  ],
                                                ),
                                                crosshair: CrosshairGuide(
                                                  selections: {
                                                    'tooltipTouch',
                                                    'tooltipMouse',
                                                  },
                                                  styles: [
                                                    PaintStyle(
                                                      strokeColor: const Color(
                                                        0xffbfbfbf,
                                                      ),
                                                    ),
                                                    PaintStyle(
                                                      strokeColor: const Color(
                                                        0x00bfbfbf,
                                                      ),
                                                    ),
                                                  ],
                                                  followPointer: [true, false],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  // Legend group
                                  Padding(
                                    padding: const EdgeInsets.only(
                                      left: 8.0,
                                      bottom: 16,
                                      top: 0,
                                    ),
                                    child: Center(
                                      child: Wrap(
                                        alignment: WrapAlignment.center,
                                        spacing: 8.0,
                                        runSpacing: 8.0,
                                        children:
                                            groupColorMap.entries.map((entry) {
                                              return Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 12,
                                                      vertical: 8,
                                                    ),
                                                margin:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 4,
                                                    ),
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(18),
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: Colors.grey
                                                          .withValues(
                                                            alpha: 0.15,
                                                          ),
                                                      blurRadius: 4,
                                                      offset: const Offset(
                                                        0,
                                                        2,
                                                      ),
                                                    ),
                                                  ],
                                                  border: Border.all(
                                                    color: entry.value
                                                        .withValues(alpha: 0.6),
                                                    width: 1.2,
                                                  ),
                                                ),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    Container(
                                                      width: 10,
                                                      height: 10,
                                                      decoration: BoxDecoration(
                                                        color: entry.value,
                                                        shape: BoxShape.circle,
                                                      ),
                                                    ),
                                                    const SizedBox(width: 8),
                                                    Text(
                                                      entry.key,
                                                      style: const TextStyle(
                                                        fontSize: 10,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            }).toList(),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: 12),

                          // Header "All History" (statis)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  "All History",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                ),
                                _FilterButton(
                                  current: selectedProcedure,
                                  allProcedures: allProcedures,
                                  onPick: (val) {
                                    setState(() => selectedProcedure = val);
                                  },
                                ),
                              ],
                            ),
                          ),

                          // ==========================
                          // HANYA HISTORY YANG SCROLL
                          // ==========================
                          Expanded(
                            child: ListView.builder(
                              itemCount: filtered.length,
                              itemBuilder: (context, idx) {
                                final item = filtered[idx];
                                final proc =
                                    item['procedure']?.toString() ?? '-';
                                final grp = item['group']?.toString() ?? '-';
                                final pts = item['totalPoints'] as num? ?? 0;

                                final isDone = pts > 0;

                                return Card(
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 5,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                    side: BorderSide(
                                      color: Colors.grey.shade300,
                                    ),
                                  ),
                                  elevation: 0,
                                  child: Container(
                                    padding: const EdgeInsets.all(14),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                grp,
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 12,
                                                  color: Colors.grey,
                                                ),
                                              ),
                                              const SizedBox(height: 2),
                                              Text(
                                                proc,
                                                style: const TextStyle(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w600,
                                                  color: Color(0xFF084287),
                                                ),
                                              ),
                                              Text(
                                                'Points: $pts',
                                                style: const TextStyle(
                                                  fontSize: 12,
                                                  color: Colors.black54,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(width: 14),
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Icon(
                                              isDone
                                                  ? Icons.check_circle
                                                  : Icons.cancel,
                                              color:
                                                  isDone
                                                      ? Colors.green
                                                      : Colors.red[400],
                                              size: 26,
                                            ),
                                            const SizedBox(height: 8),
                                            Text(
                                              isDone
                                                  ? "Already rated"
                                                  : "Not yet rated",
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color:
                                                    isDone
                                                        ? Colors.green
                                                        : Colors.red[400],
                                                fontSize: 11,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    )),
      ),
    );
  }
}

class _FilterButton extends StatelessWidget {
  final String? current;
  final List<String> allProcedures;
  final ValueChanged<String?> onPick;

  const _FilterButton({
    required this.current,
    required this.allProcedures,
    required this.onPick,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        foregroundColor: Colors.black87,
        backgroundColor: Colors.grey[200],
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: Color(0x11000000)),
        ),
      ),
      onPressed: () async {
        final result = await showDialog<String?>(
          context: context,
          builder:
              (context) => SimpleDialog(
                title: const Text('Filter Prosedur'),
                children: [
                  SimpleDialogOption(
                    child: Row(
                      children: [
                        Icon(
                          current == null
                              ? Icons.radio_button_checked
                              : Icons.radio_button_unchecked,
                          color: current == null ? Colors.blue : Colors.grey,
                          size: 20,
                        ),
                        const SizedBox(width: 10),
                        const Text('Semua'),
                      ],
                    ),
                    onPressed: () => Navigator.of(context).pop(null),
                  ),
                  ...allProcedures.map(
                    (proc) => SimpleDialogOption(
                      child: Row(
                        children: [
                          Icon(
                            current == proc
                                ? Icons.radio_button_checked
                                : Icons.radio_button_unchecked,
                            color: current == proc ? Colors.blue : Colors.grey,
                            size: 20,
                          ),
                          const SizedBox(width: 10),
                          Text(proc),
                        ],
                      ),
                      onPressed: () => Navigator.of(context).pop(proc),
                    ),
                  ),
                ],
              ),
        );
        onPick(result);
      },
      child: Row(
        children: [
          Text(
            current ?? "Filter",
            style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13),
          ),
          const SizedBox(width: 4),
          const Icon(Icons.tune, size: 19),
        ],
      ),
    );
  }
}

class _YAxisPainter extends CustomPainter {
  final num min;
  final num max;
  final int nTicks;

  _YAxisPainter({required this.min, required this.max, this.nTicks = 6});

  @override
  void paint(Canvas canvas, Size size) {
    final double step = (max - min) / (nTicks - 1).clamp(1, nTicks).toDouble();
    const textStyle = TextStyle(fontSize: 10, color: Colors.black54);
    final double oneHeight = size.height / (nTicks - 1);

    for (int i = 0; i < nTicks; i++) {
      final y = size.height - (i * oneHeight);
      final value = min + i * step;
      final label = value.round().toString();
      final textSpan = TextSpan(text: label, style: textStyle);
      final tp = TextPainter(text: textSpan, textDirection: TextDirection.ltr);
      tp.layout();

      canvas.drawLine(
        Offset(size.width - 8, y),
        Offset(size.width, y),
        Paint()..color = Colors.black26,
      );
      tp.paint(canvas, Offset(size.width - tp.width - 10, y - tp.height / 2));
    }
  }

  @override
  bool shouldRepaint(_YAxisPainter oldDelegate) {
    return min != oldDelegate.min ||
        max != oldDelegate.max ||
        nTicks != oldDelegate.nTicks;
  }
}

num _findYMinSafe(List<Map<String, dynamic>> data) {
  if (data.isEmpty) return 0;
  num minVal = data.first['totalPoints'] as num? ?? 0;
  for (final e in data) {
    final v = e['totalPoints'] as num? ?? 0;
    if (v < minVal) minVal = v;
  }
  return minVal;
}

num _findYMaxSafe(List<Map<String, dynamic>> data) {
  if (data.isEmpty) return 1;
  num maxVal = data.first['totalPoints'] as num? ?? 0;
  for (final e in data) {
    final v = e['totalPoints'] as num? ?? 0;
    if (v > maxVal) maxVal = v;
  }
  if (maxVal == 0) return 1;
  return maxVal;
}
