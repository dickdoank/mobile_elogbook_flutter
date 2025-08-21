// Helper to extract unique groups for legend
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:graphic/graphic.dart';
import 'package:urolog/features/ppds/dashboard_detail_card/presentation/view/data.dart';
import 'package:urolog/gen/assets.gen.dart';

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

class DashboardDetailCardScreen extends StatefulWidget {
  const DashboardDetailCardScreen({super.key});

  @override
  State<DashboardDetailCardScreen> createState() =>
      _DashboardDetailCardScreenState();
}

class _DashboardDetailCardScreenState extends State<DashboardDetailCardScreen> {
  String? selectedProcedure;
  static const double kChartPixelPerProcedure = 60;
  List<String> get allProcedures {
    final procedures = {
      for (var item in complexGroupData) item['procedure'] as String,
    };
    final procList = procedures.toList()..sort();
    return procList;
  }

  List<Map<String, dynamic>> get filteredAggregatedProcedurePoints {
    if (selectedProcedure == null) return aggregatedProcedurePoints;
    return aggregatedProcedurePoints
        .where((e) => e['procedure'] == selectedProcedure)
        .toList();
  }

  /// Aggregates procedure points for each procedure/group combination.
  List<Map<String, dynamic>> get aggregatedProcedurePoints {
    final Map<String, Map<String, num>> groupProcedurePoints = {};
    for (final data in complexGroupData) {
      final String group = data['group'] as String;
      final String procedure = data['procedure'] as String;
      final num points = data['points'] as num;

      groupProcedurePoints.putIfAbsent(group, () => {});
      groupProcedurePoints[group]!.update(
        procedure,
        (value) => value + points,
        ifAbsent: () => points,
      );
    }

    // Flatten to a list for chart library
    final List<Map<String, dynamic>> result = [];
    groupProcedurePoints.forEach((group, procMap) {
      procMap.forEach((procedure, totalPoints) {
        result.add({
          'group': group,
          'procedure': procedure,
          'totalPoints': totalPoints,
        });
      });
    });

    // Sort by procedure for consistent X axis
    result.sort((a, b) => a['procedure'].compareTo(b['procedure']));
    return result;
  }

  /// Calculate a width that ensures each procedure shows clearly (e.g., 120px per unique procedure)
  double get chartWidth {
    final procedures = {
      for (var item in aggregatedProcedurePoints) item['procedure'] as String,
    };
    return (procedures.length * kChartPixelPerProcedure).toDouble().clamp(
      350,
      2000,
    );
  }

  @override
  Widget build(BuildContext context) {
    final chartData = filteredAggregatedProcedurePoints;

    // Assign colors to each group for the legend and for the chart
    final palette = Defaults.colors10;
    final groupColorMap = getGroupColorMap(chartData, palette);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Detail Card'),
        leading: IconButton(
          icon: SvgPicture.asset(Assets.icons.backNavigator),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 0.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // --- The current chart card ---
              Card(
                child: Center(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Container(
                        padding: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                        child: Row(
                          children: [
                            // Left: Information icon
                            IconButton(
                              icon: const Icon(
                                Icons.info_outline,
                                color: Colors.blueAccent,
                                size: 20,
                              ),
                              onPressed: () {
                                // You can show a dialog or info here
                                showDialog(
                                  context: context,
                                  builder:
                                      (context) => AlertDialog(
                                        title: const Text('Informasi Grafik'),
                                        content: const Text(
                                          'Penjelasan mengenai Grafik Tindakan...',
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed:
                                                () =>
                                                    Navigator.of(context).pop(),
                                            child: const Text("Close"),
                                          ),
                                        ],
                                      ),
                                );
                              },
                            ),
                            // Center: Title text
                            Expanded(
                              child: Center(
                                child: Text(
                                  'Grafik Tindakan',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),

                            // Right: Dropdown for procedure filter
                            TextButton(
                              style: TextButton.styleFrom(
                                foregroundColor: Colors.black87,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                backgroundColor: Colors.grey[100],
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                  side: const BorderSide(
                                    color: Color(0x22000000),
                                  ),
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
                                                  selectedProcedure == null
                                                      ? Icons
                                                          .radio_button_checked
                                                      : Icons
                                                          .radio_button_unchecked,
                                                  color:
                                                      selectedProcedure == null
                                                          ? Colors.blue
                                                          : Colors.grey,
                                                  size: 20,
                                                ),
                                                const SizedBox(width: 10),
                                                const Text('All'),
                                              ],
                                            ),
                                            onPressed: () {
                                              Navigator.of(context).pop(
                                                null,
                                              ); // null clears the filter
                                            },
                                          ),
                                          ...allProcedures.map(
                                            (proc) => SimpleDialogOption(
                                              child: Row(
                                                children: [
                                                  Icon(
                                                    selectedProcedure == proc
                                                        ? Icons
                                                            .radio_button_checked
                                                        : Icons
                                                            .radio_button_unchecked,
                                                    color:
                                                        selectedProcedure ==
                                                                proc
                                                            ? Colors.blue
                                                            : Colors.grey,
                                                    size: 20,
                                                  ),
                                                  const SizedBox(width: 10),
                                                  Text(proc),
                                                ],
                                              ),
                                              onPressed: () {
                                                Navigator.of(context).pop(proc);
                                              },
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
                                  const Icon(Icons.filter_list, size: 10),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(
                          top: 10,
                          right: 10,
                          bottom: 0,
                        ),
                        padding: const EdgeInsets.only(bottom: 0),
                        height: 220,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Fixed vertical axis
                            Container(
                              width: 38,
                              height: 180,
                              alignment: Alignment.centerRight,
                              margin: const EdgeInsets.only(
                                right: 0,
                                bottom: 0,
                              ),
                              child: CustomPaint(
                                size: const Size(38, 180),
                                painter: _YAxisPainter(
                                  min: _findYMin(chartData),
                                  max: _findYMax(chartData),
                                  nTicks: 6,
                                ),
                              ),
                            ),
                            // Scrollable chart only in X
                            Expanded(
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: SizedBox(
                                  width: chartWidth,
                                  height: 200,
                                  child: Chart(
                                    data: chartData,
                                    variables: {
                                      'procedure': Variable(
                                        accessor:
                                            (Map map) =>
                                                map['procedure'] as String,
                                        scale: OrdinalScale(inflate: true),
                                      ),
                                      'totalPoints': Variable(
                                        accessor:
                                            (Map map) =>
                                                map['totalPoints'] as num,
                                      ),
                                      'group': Variable(
                                        accessor:
                                            (Map map) => map['group'] as String,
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
                                          value: BasicLineShape(smooth: true),
                                        ),
                                        size: SizeEncode(value: 2.0),
                                        color: ColorEncode(
                                          variable: 'group',
                                          values: groupColorMap.values.toList(),
                                        ),
                                      ),
                                      PointMark(
                                        color: ColorEncode(
                                          variable: 'group',
                                          values: groupColorMap.values.toList(),
                                        ),
                                      ),
                                    ],
                                    axes: [
                                      // Remove left axis, only keep bottom
                                      Defaults.horizontalAxis,
                                    ],
                                    selections: {
                                      'tooltipMouse': PointSelection(
                                        on: {GestureType.hover},
                                        devices: {PointerDeviceKind.mouse},
                                      ),
                                      'groupMouse': PointSelection(
                                        on: {GestureType.hover},
                                        variable: 'group',
                                        devices: {PointerDeviceKind.mouse},
                                      ),
                                      'tooltipTouch': PointSelection(
                                        on: {
                                          GestureType.scaleUpdate,
                                          GestureType.tapDown,
                                          GestureType.longPressMoveUpdate,
                                        },
                                        devices: {PointerDeviceKind.touch},
                                      ),
                                      'groupTouch': PointSelection(
                                        on: {
                                          GestureType.scaleUpdate,
                                          GestureType.tapDown,
                                          GestureType.longPressMoveUpdate,
                                        },
                                        variable: 'group',
                                        devices: {PointerDeviceKind.touch},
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
                                          strokeColor: const Color(0xffbfbfbf),
                                        ),
                                        PaintStyle(
                                          strokeColor: const Color(0x00bfbfbf),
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

                      // Group Legend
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
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 8,
                                    ),
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(18),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withValues(
                                            alpha: 0.15,
                                          ),
                                          blurRadius: 4,
                                          offset: const Offset(0, 2),
                                        ),
                                      ],
                                      border: Border.all(
                                        color: entry.value.withValues(
                                          alpha: 0.6,
                                        ),
                                        width: 1.2,
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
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
                                            fontWeight: FontWeight.w500,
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
                    TextButton(
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.black87,
                        backgroundColor: Colors.grey[200],
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 7,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: const BorderSide(color: Color(0x11000000)),
                        ),
                      ),
                      onPressed: () async {
                        String? result = await showDialog<String?>(
                          context: context,
                          builder:
                              (context) => SimpleDialog(
                                title: const Text('Filter Prosedur'),
                                children: [
                                  SimpleDialogOption(
                                    child: Row(
                                      children: [
                                        Icon(
                                          selectedProcedure == null
                                              ? Icons.radio_button_checked
                                              : Icons.radio_button_unchecked,
                                          color:
                                              selectedProcedure == null
                                                  ? Colors.blue
                                                  : Colors.grey,
                                          size: 20,
                                        ),
                                        const SizedBox(width: 10),
                                        const Text('Semua'),
                                      ],
                                    ),
                                    onPressed: () {
                                      Navigator.of(
                                        context,
                                      ).pop(null); // clear filter
                                    },
                                  ),
                                  ...allProcedures.map(
                                    (proc) => SimpleDialogOption(
                                      child: Row(
                                        children: [
                                          Icon(
                                            selectedProcedure == proc
                                                ? Icons.radio_button_checked
                                                : Icons.radio_button_unchecked,
                                            color:
                                                selectedProcedure == proc
                                                    ? Colors.blue
                                                    : Colors.grey,
                                            size: 20,
                                          ),
                                          const SizedBox(width: 10),
                                          Text(proc),
                                        ],
                                      ),
                                      onPressed: () {
                                        Navigator.of(context).pop(proc);
                                      },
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
                        children: [
                          Text(
                            selectedProcedure ?? "Filter",
                            style: const TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(Icons.tune, size: 19),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              // --- New: List of small cards ---
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: complexGroupData.length,
                itemBuilder: (context, idx) {
                  final item = complexGroupData[idx];

                  // For demo use: create a 'done' bool; replace logic as needed.
                  final bool isDone =
                      (idx % 2 == 0); // Or use item['done'] etc.

                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                      side: BorderSide(color: Colors.grey.shade300),
                    ),
                    elevation: 0,
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // LEFT side info (column)
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Top: Date & Time
                                Text(
                                  item['date'].toString(),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),
                                // Middle: Procedure Name
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 2.0,
                                  ),
                                  child: Text(
                                    item['procedure'].toString(),
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF084287),
                                    ),
                                  ),
                                ),
                                // Bottom: Name
                                Text(
                                  item['name'].toString(),
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 14),
                          // RIGHT side info (column)
                          Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              // Top: Status icon
                              Icon(
                                isDone ? Icons.check_circle : Icons.cancel,
                                color: isDone ? Colors.green : Colors.red[400],
                                size: 26,
                              ),
                              const SizedBox(height: 8),
                              // Bottom: Status text
                              Text(
                                isDone ? "Already rated" : "Not yet rated",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color:
                                      isDone ? Colors.green : Colors.red[400],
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
            ],
          ),
        ),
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

      // If TextDirection.ltr is not defined, just omit the parameter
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

num _findYMin(List<Map<String, dynamic>> data) =>
    data.map((e) => e['totalPoints'] as num).reduce((a, b) => a < b ? a : b);

num _findYMax(List<Map<String, dynamic>> data) =>
    data.map((e) => e['totalPoints'] as num).reduce((a, b) => a > b ? a : b);
