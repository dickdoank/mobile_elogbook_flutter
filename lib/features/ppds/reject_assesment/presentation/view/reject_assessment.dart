// lib/features/ppds/epa_procedure_log/presentation/view/Reject_assessment.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/shared/widgets/card_list_view_detail.dart';
import 'package:urolog/shared/widgets/custom_app_bar.dart';
import 'package:urolog/utils/di.dart';

import '../../../../../app/constants/app_constants.dart';
import '../../../epa_assessment/presentation/view_model/epa_assesment_view_model.dart';

// helper format tanggal (dipakai di leftTextsBuilder)
String _fmtDate(DateTime dt) {
  String two(int v) => v.toString().padLeft(2, '0');
  return '${two(dt.day)}-${two(dt.month)}-${dt.year} ${two(dt.hour)}:${two(dt.minute)}';
}

class RejectAssessment extends StatefulWidget {
  final String statusId; // kirim "8" dari router
  const RejectAssessment({super.key, required this.statusId});

  @override
  State<RejectAssessment> createState() => _RejectAssessmentState();
}

class _RejectAssessmentState extends State<RejectAssessment> {
  late final EpaAssesmentViewModel _vm;
  late final int _statusId;

  @override
  void initState() {
    super.initState();
    _vm = EpaAssesmentViewModel();
    _statusId = int.tryParse(widget.statusId) ?? 8; // default Reject=8

    // load data setelah frame pertama
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final dynamic stored = await appData.read(kKeyUniversityID);
      final int? universityId =
          (stored is int) ? stored : int.tryParse('$stored');
      if (universityId != null) {
        await _vm.init(
          universityId: universityId,
          statusId: _statusId,
          perPage: 1,
          loadMasters: false,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _vm,
      child: const _RejectAssessmentBody(),
    );
  }
}

class _RejectAssessmentBody extends StatelessWidget {
  const _RejectAssessmentBody();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<EpaAssesmentViewModel>();

    return SafeArea(
      child: Scaffold(
        appBar: CustomAppBar(
          title: 'Reject Assessment',
          onBackPressed: () {
            // Custom back action or fallback to Navigator.pop()
            Navigator.of(context).pop();
          },
        ),
        backgroundColor: Colors.white,
        body: Padding(
          padding: EdgeInsets.only(top: 4.h, bottom: 8.h),
          child:
              vm.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : SizedBox(
                    height: MediaQuery.of(context).size.height,
                    child:
                        vm.items.isEmpty
                            ? const Center(
                              child: Text('Tidak ada data untuk ditampilkan'),
                            )
                            : CardListViewDetail(
                              status: 'Reject',
                              // jumlah item = jumlah data dari BE
                              itemCount: vm.items.length,
                              // leftTexts lama tetap dipassing tapi diabaikan oleh builder
                              leftTexts: const ['', '', ''],
                              // builder untuk setiap kartu
                              leftTextsBuilder: (index) {
                                final row = vm.items[index];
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
                                nav.toApproveEpaAssessment(vm.items.first.id);
                              },
                            ),
                  ),
        ),
      ),
    );
  }
}
