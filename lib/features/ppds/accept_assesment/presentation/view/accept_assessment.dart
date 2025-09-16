// lib/features/ppds/epa_procedure_log/presentation/view/completed_assessment.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/shared/widgets/card_list_view_detail.dart';
import 'package:urolog/shared/widgets/custom_app_bar.dart';
import 'package:urolog/utils/di.dart';

import '../../../../../app/constants/app_constants.dart';
import '../../../epa_assessment/presentation/view_model/epa_assesment_view_model.dart';

// helper format tanggal
String _fmtDate(DateTime? dt) {
  if (dt == null) return '-';
  String two(int v) => v.toString().padLeft(2, '0');
  return '${two(dt.day)}-${two(dt.month)}-${dt.year} ${two(dt.hour)}:${two(dt.minute)}';
}

class AcceptAssesment extends StatefulWidget {
  /// statusId yang ingin ditampilkan (mis. 7 untuk Completed)
  final String statusId;

  const AcceptAssesment({super.key, required this.statusId});

  @override
  State<AcceptAssesment> createState() => _AcceptAssesmentState();
}

class _AcceptAssesmentState extends State<AcceptAssesment> {
  late final EpaAssesmentViewModel _vm;

  @override
  void initState() {
    super.initState();
    _vm = EpaAssesmentViewModel();

    // load data pertama kali sesuai statusId yang dikirim
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final dynamic stored = await appData.read(kKeyUniversityID);
      final int? universityId =
          (stored is int) ? stored : int.tryParse('$stored');

      final statusId = int.tryParse(widget.statusId) ?? 7;
      await _vm.init(
        universityId: universityId,
        statusId: statusId,
        perPage: 20,
        loadMasters: false,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _vm,
      child: Scaffold(
        appBar: CustomAppBar(
          title: 'Accepted Assessment',
          onBackPressed: () => Navigator.of(context).pop(),
        ),
        backgroundColor: Colors.white,
        body: Container(
          color: Colors.white,
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 0.h),
            child: Consumer<EpaAssesmentViewModel>(
              builder: (context, vm, _) {
                if (vm.isLoading) {
                  return SizedBox(
                    height: MediaQuery.of(context).size.height * 0.6,
                    child: const Center(child: CircularProgressIndicator()),
                  );
                }

                return Padding(
                  padding: EdgeInsets.only(bottom: 8.h),
                  child: SizedBox(
                    // biar scroll tetap enak (CardListViewDetail biasanya internal scroll)
                    height: MediaThread(context).size.height,
                    child: CardListViewDetail(
                      status: "completed", // label UI saja
                      bottomPadding: MediaQuery.of(context).size.height / 4,
                      itemCount: vm.items.length,
                      // tetap isi param ini biar kompatibel dengan widget lama
                      leftTexts: const ['', '', ''],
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
                        // buka feedback/approve detail
                        nav.toApproveEpaAssessmentFeedback(vm.items[index].id);
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

// Helper kecil buat akses MediaQuery size lebih clean
extension MediaThread on BuildContext {
  Size get size => MediaQuery.of(this).size;
}
