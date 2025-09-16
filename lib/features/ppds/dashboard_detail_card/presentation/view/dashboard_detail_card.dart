// lib/features/ppds/dashboard_detail_card/presentation/view/dashboard_detail_card_screen.dart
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
  String? selectedProcedureChart;
  String? selectedProcedureHistory;
  static const double kChartPixelPerProcedure = 60;

  // untuk filterHistoryId
  int? _selectedProcedureHistoryId;
  int? _selectedProcedureChartId;
  String? _selectedProcedureNameHistory;
  String? _selectedProcedureNameChart;
  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      final vm = context.read<DashboardDetailCardViewModel>();
      await vm.fetchDashboardCardDetail(
        widget.setupId,
        showHistory: true,
        historySize: 6,
      );

      // load master procedures
      final epaVm = context.read<EpaAssesmentViewModel>();
      await epaVm.loadProcedures();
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
    if (selectedProcedureChart == null) return rows;
    return rows.where((e) => e['procedure'] == selectedProcedureChart).toList();
  }

  // filter lokal utk chart
  List<Map<String, dynamic>> _filteredHistory(List<Map<String, dynamic>> rows) {
    if (selectedProcedureHistory == null) return rows;
    return rows
        .where((e) => e['procedure'] == selectedProcedureHistory)
        .toList();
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

    // ====== HANYA UBAH BAGIAN CHART ======
    // 1) Tetap pakai filter prosedur lokal (jika ada)
    final filteredByProcedure = _filteredRows(rows);

    // 2) Batasi group hanya 'PPDS' & 'Konsulen' (hilangkan Mahasiswa/PPDS warna hijau)
    final chartData =
        filteredByProcedure
            .where((e) => e['group'] == 'PPDS' || e['group'] == 'Konsulen')
            .toList();

    // 3) Skala Y minimal 0..6 (seperti Figma)
    final yMin = 0;
    final rawMax = _findYMaxSafe(chartData);
    final yMax = rawMax < 6 ? 6 : rawMax;

    // 4) Warna fix: PPDS = biru, Konsulen = oranye
    const ppdsColor = Colors.blue;
    const konsulenColor = Colors.orange;

    final allProcedures = _allProcedures(rows);

    // ambil history dari response (TIDAK DIUBAH)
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
                          // ===== Kartu Chart (UI selain chart tidak diubah) =====
                          Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 0,
                            child: Center(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  // Header chart (info + title + filter) — TIDAK DIUBAH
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
                                                              selectedProcedureChart ==
                                                                      null
                                                                  ? Icons
                                                                      .radio_button_checked
                                                                  : Icons
                                                                      .radio_button_unchecked,
                                                              color:
                                                                  selectedProcedureChart ==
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
                                                                selectedProcedureChart ==
                                                                        proc
                                                                    ? Icons
                                                                        .radio_button_checked
                                                                    : Icons
                                                                        .radio_button_unchecked,
                                                                color:
                                                                    selectedProcedureChart ==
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
                                              selectedProcedureChart = result;
                                              _selectedProcedureNameChart =
                                                  result;
                                              _selectedProcedureChartId =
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
                                                  _selectedProcedureChartId,
                                            );
                                          },
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Text(
                                                selectedProcedureChart ?? 'All',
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

                                  // ===== Chart (HANYA BAGIAN INI YANG DIUBAH) =====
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
                                        // custom Y axis kiri (0..6 seperti Figma)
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
                                              width: _chartWidth(chartData),
                                              height: 200,
                                              child: Chart(
                                                data: chartData,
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
                                                    scale: LinearScale(
                                                      min: yMin.toDouble(),
                                                      max: yMax.toDouble(),
                                                    ),
                                                  ),
                                                  'group': Variable(
                                                    accessor:
                                                        (Map map) =>
                                                            map['group']
                                                                as String,
                                                  ),
                                                },
                                                coord: RectCoord(
                                                  horizontalRange: [0.02, 0.98],
                                                  verticalRange: [0, 1],
                                                ),
                                                marks: [
                                                  // Garis halus (smooth)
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
                                                      values: [
                                                        ppdsColor,
                                                        konsulenColor,
                                                      ],
                                                    ),
                                                  ),
                                                  // Titik bulat pada node
                                                  PointMark(
                                                    position:
                                                        Varset('procedure') *
                                                        Varset('totalPoints') /
                                                        Varset('group'),
                                                    size: SizeEncode(value: 4),
                                                    shape: ShapeEncode(
                                                      value: CircleShape(),
                                                    ),
                                                    color: ColorEncode(
                                                      variable: 'group',
                                                      values: [
                                                        ppdsColor,
                                                        konsulenColor,
                                                      ],
                                                    ),
                                                    elevation: ElevationEncode(
                                                      value: 0,
                                                    ),
                                                  ),
                                                ],
                                                // X-axis bawah saja (label URS1..)
                                                axes: [Defaults.horizontalAxis],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  // ===== Legend (fix 2 item) =====
                                  Padding(
                                    padding: const EdgeInsets.only(
                                      left: 8.0,
                                      bottom: 16,
                                      top: 0,
                                    ),
                                    child: Center(
                                      child: Wrap(
                                        alignment: WrapAlignment.center,
                                        spacing: 12.0,
                                        runSpacing: 8.0,
                                        children: [
                                          _buildLegendItem('PPDS', ppdsColor),
                                          _buildLegendItem(
                                            'Konsulen',
                                            konsulenColor,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: 12),

                          // ===== Header "All History" ===== (TIDAK DIUBAH)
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
                                  current: selectedProcedureHistory,
                                  allProcedures:
                                      procedureMaster, // << ambil dari master, bukan chart
                                  onPick: (val) async {
                                    setState(() {
                                      selectedProcedureHistory = val?.nama;
                                      _selectedProcedureNameHistory = val?.nama;
                                      _selectedProcedureHistoryId =
                                          val?.id; // << langsung ambil ID dari ProcedurLogData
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
                                      filterHistoryId:
                                          _selectedProcedureHistoryId,
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),

                          // ===== LIST HISTORY (TIDAK DIUBAH) =====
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
                                          child: const Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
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

  // Legend kecil berbentuk pill
  Widget _buildLegendItem(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withOpacity(0.6), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}

class _FilterButton extends StatelessWidget {
  final String? current;
  final List<ProcedurLogData> allProcedures;
  final ValueChanged<ProcedurLogData?> onPick;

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
        minimumSize: const Size(0, 0), // biar bisa mengecil
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        visualDensity: const VisualDensity(horizontal: -2, vertical: -2),
      ),
      onPressed: () async {
        final result = await showDialog<ProcedurLogData?>(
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
                            current == proc.nama
                                ? Icons.radio_button_checked
                                : Icons.radio_button_unchecked,
                            color:
                                current == proc.nama
                                    ? Colors.blue
                                    : Colors.grey,
                            size: 20,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              proc.nama ?? '-',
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
        mainAxisSize: MainAxisSize.min,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 100, // atur sesuai lebar yg aman
            ),
            child: Text(
              current ?? "Filter",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13),
            ),
          ),
          const SizedBox(width: 4),
          const Icon(Icons.tune, size: 19),
        ],
      ),
    );
  }
}

/// Painter sederhana untuk sumbu-Y kiri agar tampak seperti Figma (0..6)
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
      final tp = TextPainter(
        text: TextSpan(text: label, style: textStyle),
        textDirection: TextDirection.ltr,
      );
      tp.layout();

      // tick pendek (seperti figma)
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
