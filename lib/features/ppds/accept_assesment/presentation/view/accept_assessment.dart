// lib/features/ppds/epa_procedure_log/presentation/view/completed_assessment.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/shared/widgets/card_list_view_detail.dart';
import 'package:urolog/shared/widgets/custom_app_bar.dart';
import 'package:urolog/utils/di.dart';

import '../../../epa_assessment/presentation/view_model/epa_assesment_view_model.dart';

/// ganti sesuai BE kalau berbeda
const int REJECTED_STATUS_ID = 9; // <- EDIT kalau ID "rejected" bukan 9

// helper format tanggal
String _fmtDate(DateTime dt) {
  String two(int v) => v.toString().padLeft(2, '0');
  return '${two(dt.day)}-${two(dt.month)}-${dt.year} ${two(dt.hour)}:${two(dt.minute)}';
}

class AcceptAssesment extends StatefulWidget {
  final String statusId; // biasanya 7 (Completed)
  const AcceptAssesment({super.key, required this.statusId});

  @override
  State<AcceptAssesment> createState() => _AcceptAssesmentState();
}

class _AcceptAssesmentState extends State<AcceptAssesment> {
  late final EpaAssesmentViewModel _vm;
  int _selectedTab = 0; // 0=Completed, 1=Rejected

  @override
  void initState() {
    super.initState();
    _vm = EpaAssesmentViewModel();

    // load pertama: Completed
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final dynamic stored = await appData.read('kKeyMahasiswaID');
      final int? mahasiswaId =
          (stored is int) ? stored : int.tryParse('$stored');

      if (mahasiswaId == null) return;

      final completedStatusId = int.tryParse(widget.statusId) ?? 7;
      await _vm.init(
        mahasiswaId: mahasiswaId,
        statusId: completedStatusId,
        perPage: 20,
        loadMasters: false,
      );
    });
  }

  Future<void> _loadByTab() async {
    final dynamic stored = await appData.read('kKeyMahasiswaID');
    final int? mahasiswaId = (stored is int) ? stored : int.tryParse('$stored');
    if (mahasiswaId == null) return;

    final completedStatusId = int.tryParse(widget.statusId) ?? 7;
    final statusId = _selectedTab == 0 ? completedStatusId : REJECTED_STATUS_ID;

    await _vm.init(
      mahasiswaId: mahasiswaId,
      statusId: statusId,
      perPage: 20,
      loadMasters: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _vm,
      child: _AcceptAssesmentBody(
        selectedTab: _selectedTab,
        onTabChanged: (idx) async {
          setState(() => _selectedTab = idx);
          await _loadByTab();
        },
      ),
    );
  }
}

class _AcceptAssesmentBody extends StatefulWidget {
  final int selectedTab;
  final ValueChanged<int> onTabChanged;
  const _AcceptAssesmentBody({
    super.key,
    required this.selectedTab,
    required this.onTabChanged,
  });

  @override
  State<_AcceptAssesmentBody> createState() => _AcceptAssesmentBodyState();
}

class _AcceptAssesmentBodyState extends State<_AcceptAssesmentBody> {
  final List<String> _tabs = ['Completed', 'Rejected'];

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<EpaAssesmentViewModel>();

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Accepted Assessment',
        onBackPressed: () => Navigator.of(context).pop(),
      ),
      backgroundColor: Colors.white,
      body: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 0.h),
          child: Column(
            children: [
              SizedBox(height: 16.h),
              // Segmented chip tabs (UI tetap)
              Container(
                width: double.infinity,
                height: 40.h,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(50),
                ),
                padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 2),
                child: Row(
                  children:
                      _tabs.map((tab) {
                        final isSelected = _tabs[widget.selectedTab] == tab;
                        return Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 1.0,
                            ),
                            child: ChoiceChip(
                              label: Text(tab),
                              selected: isSelected,
                              onSelected:
                                  (_) =>
                                      widget.onTabChanged(_tabs.indexOf(tab)),
                              selectedColor: Colors.white,
                              backgroundColor: Colors.grey[200],
                              labelStyle: const TextStyle(
                                color: Colors.black87,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                ),
              ),
              SizedBox(height: 16.h),

              // === LIST ===
              // UI kamu tetap — kita cuma isi via itemCount + builder
              Padding(
                padding: EdgeInsets.only(bottom: 8.h),
                child: SizedBox(
                  height: MediaQuery.of(context).size.height,
                  child:
                      vm.isLoading
                          ? const Center(child: CircularProgressIndicator())
                          : CardListViewDetail(
                            status:
                                widget.selectedTab == 0
                                    ? "completed"
                                    : "rejected",
                            bottomPadding:
                                MediaQuery.of(context).size.height / 4,
                            // penting: jumlah item mengikuti data BE
                            itemCount: vm.items.length,
                            // biar kompatibel dengan konstruktor lama
                            leftTexts: const ['', '', ''],
                            // builder untuk setiap row
                            leftTextsBuilder: (i) {
                              final row = vm.items[i];
                              return [
                                _fmtDate(row.tanggalWaktuLog),
                                row.tindakanNama.isEmpty
                                    ? row.namaKegiatan
                                    : row.tindakanNama,
                                row.konsulenNama.isEmpty
                                    ? '-'
                                    : 'dr. ${row.konsulenNama}',
                              ];
                            },
                            onItemTap: (index, text) {
                              // completed → approved, rejected → rejected
                              final feedback =
                                  widget.selectedTab == 0
                                      ? 'approved'
                                      : 'rejected';
                              nav.toApproveEpaAssessmentFeedback(
                                vm.items.first.id,
                              );
                            },
                          ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
