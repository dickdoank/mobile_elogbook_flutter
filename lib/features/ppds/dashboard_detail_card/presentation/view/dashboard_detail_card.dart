// lib/features/ppds/dashboard_detail_card/presentation/view/dashboard_detail_card_screen.dart
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:graphic/graphic.dart';
import 'package:provider/provider.dart';
import 'package:urolog/features/ppds/dashboard_detail_card/presentation/detail_view_model/detail_view_model.dart';
import 'package:urolog/features/ppds/epa_assessment/model/procedure_response_model.dart';
import 'package:urolog/shared/widgets/custom_app_bar.dart';

import '../../../epa_assessment/presentation/view_model/epa_assesment_view_model.dart';
import '../../../home/model/dashboard_card_ppds_detail_response.dart';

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
  final int setupId;
  const DashboardDetailCardScreen({super.key, required this.setupId});

  @override
  State<DashboardDetailCardScreen> createState() =>
      _DashboardDetailCardScreenState();
}

class _DashboardDetailCardScreenState extends State<DashboardDetailCardScreen> {
  String? selectedProcedure;
  static const double kChartPixelPerProcedure = 60;

  // untuk filterHistoryId
  int? _selectedProcedureId;
  String? _selectedProcedureName;

  @override
  void initState() {
    super.initState();
    // load awal + history aktif
    Future.microtask(() {
      final vm = context.read<DashboardDetailCardViewModel>();
      vm.fetchDashboardCardDetail(
        widget.setupId,
        showHistory: true,
        historySize: 6,
      );
    });
  }

  // map nama prosedur -> id (dari master)
  int? _findProcedureIdByName(List<ProcedurLogData> items, String? name) {
    if (name == null || name.isEmpty) return null;
    for (final d in items) {
      if ((d.nama ?? '') == name) return d.id;
    }
    return null;
  }

  // daftar prosedur unik dari rows chart
  List<String> _allProcedures(List<Map<String, dynamic>> rows) {
    final procedures = {for (var item in rows) item['procedure'] as String};
    final procList = procedures.toList()..sort();
    return procList;
  }

  // filter lokal utk chart
  List<Map<String, dynamic>> _filteredRows(List<Map<String, dynamic>> rows) {
    if (selectedProcedure == null) return rows;
    return rows.where((e) => e['procedure'] == selectedProcedure).toList();
  }

  // width chart dinamis
  double _chartWidth(List<Map<String, dynamic>> rows) {
    final procs = {for (var item in rows) item['procedure'] as String};
    return (procs.length * kChartPixelPerProcedure).toDouble().clamp(350, 2000);
  }

  String _fmtDate(DateTime? dt) {
    if (dt == null) return '-';
    String two(int v) => v.toString().padLeft(2, '0');
    return '${two(dt.day)}-${two(dt.month)}-${dt.year} ${two(dt.hour)}:${two(dt.minute)}';
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<DashboardDetailCardViewModel>();
    final epaVm = context.watch<EpaAssesmentViewModel?>();
    // master prosedur (untuk ambil id)
    final procedureMaster =
        epaVm?.procedures?.data ?? const <ProcedurLogData>[];

    // rows untuk chart dari ViewModel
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

    // ambil history dari response
    final histories = vm.resp?.data?.history ?? const <DetailCardHistory>[];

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
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          // ===== Kartu Chart =====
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
                                                      'Grafik menampilkan total poin/angka per prosedur berdasarkan kelompok (dataset).',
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
                                                              Expanded(
                                                                child: Text(
                                                                  proc,
                                                                  maxLines: 1,
                                                                  overflow:
                                                                      TextOverflow
                                                                          .ellipsis,
                                                                ),
                                                              ),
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

                                            // set pilihan & panggil ulang API utk history
                                            setState(() {
                                              selectedProcedure = result;
                                              _selectedProcedureName = result;
                                              _selectedProcedureId =
                                                  _findProcedureIdByName(
                                                    procedureMaster,
                                                    result,
                                                  );
                                            });

                                            final vm =
                                                context
                                                    .read<
                                                      DashboardDetailCardViewModel
                                                    >();
                                            await vm.fetchDashboardCardDetail(
                                              widget.setupId,
                                              showHistory: true,
                                              historySize: 6,
                                              filterHistoryId:
                                                  _selectedProcedureId,
                                            );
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

                                  // Chart (scroll horizontal)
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
                                        // custom Y axis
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
                                        // chart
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

                          // ===== Header "All History" =====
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
                                  onPick: (val) async {
                                    setState(() {
                                      selectedProcedure = val;
                                      _selectedProcedureName = val;
                                      _selectedProcedureId =
                                          _findProcedureIdByName(
                                            procedureMaster,
                                            val,
                                          );
                                    });
                                    // panggil ulang detail card utk filter history
                                    final vm =
                                        context
                                            .read<
                                              DashboardDetailCardViewModel
                                            >();
                                    await vm.fetchDashboardCardDetail(
                                      widget.setupId,
                                      showHistory: true,
                                      historySize: 6,
                                      filterHistoryId: _selectedProcedureId,
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),

                          // ===== LIST HISTORY (scroll) =====
                          Expanded(
                            child: ListView.builder(
                              itemCount: histories.length,
                              itemBuilder: (context, idx) {
                                final h = histories[idx];

                                final dateStr = _fmtDate(h.inisiateDate);
                                final title = h.title ?? '-';
                                final doctor = h.konsulenNama ?? '-';

                                return Card(
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 6,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    side: BorderSide(
                                      color: Colors.grey.shade300,
                                      width: 1,
                                    ),
                                  ),
                                  elevation: 0,
                                  child: Padding(
                                    padding: const EdgeInsets.all(12),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        // kiri
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              // tanggal
                                              Text(
                                                dateStr,
                                                style: const TextStyle(
                                                  fontSize: 12,
                                                  color: Colors.black54,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              const SizedBox(height: 6),
                                              // judul
                                              Text(
                                                title,
                                                style: const TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w700,
                                                  color: Colors.black87,
                                                ),
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              const SizedBox(height: 6),
                                              // dokter
                                              Text(
                                                'dr. $doctor',
                                                style: const TextStyle(
                                                  fontSize: 13,
                                                  color: Colors.black87,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ],
                                          ),
                                        ),

                                        const SizedBox(width: 12),

                                        // kanan: pill "Sudah dinilai"
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 12,
                                            vertical: 10,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(
                                              16,
                                            ),
                                            border: Border.all(
                                              color: Colors.grey.shade300,
                                              width: 1,
                                            ),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black.withOpacity(
                                                  0.03,
                                                ),
                                                blurRadius: 6,
                                                offset: const Offset(0, 2),
                                              ),
                                            ],
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: const [
                                              Icon(
                                                Icons.check_circle,
                                                color: Colors.green,
                                                size: 20,
                                              ),
                                              SizedBox(width: 8),
                                              Text(
                                                'Sudah dinilai',
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  color: Colors.black54,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ],
                                          ),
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
                          Expanded(
                            child: Text(
                              proc,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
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
