// lib/features/ppds/epa_procedure_log/presentation/view/epa_active_assessment.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/shared/widgets/card_list_view_detail.dart';
import 'package:urolog/shared/widgets/custom_app_bar.dart';
import 'package:urolog/utils/di.dart';

import '../../../../../app/constants/app_constants.dart';
import '../../../epa_assessment/presentation/view_model/epa_assesment_view_model.dart';

String _fmtDate(DateTime dt) {
  String two(int v) => v.toString().padLeft(2, '0');
  return '${two(dt.day)}-${two(dt.month)}-${dt.year} ${two(dt.hour)}:${two(dt.minute)}';
}

class PendingAssesment extends StatefulWidget {
  final String statusId;
  const PendingAssesment({super.key, required this.statusId});

  @override
  State<PendingAssesment> createState() => _PendingAssessmentState();
}

class _PendingAssessmentState extends State<PendingAssesment> {
  late final int _statusId;
  late final EpaAssesmentViewModel _vm;

  @override
  void initState() {
    super.initState();
    _statusId = int.tryParse(widget.statusId) ?? 3;
    _vm = EpaAssesmentViewModel();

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
      child: const _PendingAssessmentBody(),
    );
  }
}

class _PendingAssessmentBody extends StatelessWidget {
  const _PendingAssessmentBody();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<EpaAssesmentViewModel>();

    // Ambil 1 data (atau kosong kalau belum ada)
    final row = vm.items.isNotEmpty ? vm.items.first : null;
    final leftTexts =
        row == null
            ? const ['', '', '']
            : [
              _fmtDate(row.tanggalWaktuLog),
              row.tindakanNama.isEmpty ? row.namaKegiatan : row.tindakanNama,
              row.konsulenNama.isEmpty ? '-' : 'dr. ${row.konsulenNama}',
            ];

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Pending Assessment',
        onBackPressed: () => Navigator.of(context).pop(),
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: SizedBox(
          height: MediaQuery.of(context).size.height,
          child: CardListViewDetail(
            itemCount: vm.items.length,
            leftTexts: leftTexts,
            onItemTap: (index, text) {
              nav.toApproveEpaAssessment(vm.items.first.id);
            },
          ),
        ),
      ),
    );
  }
}
