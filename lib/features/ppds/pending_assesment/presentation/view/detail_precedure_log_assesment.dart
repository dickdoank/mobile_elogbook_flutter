// lib/features/ppds/epa_assessment/presentation/view/detail_procedure_log_assesment.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'package:urolog/gen/colors.gen.dart';
import 'package:urolog/shared/common_widgets/custom_form_field.dart';

// VM (pakai detail yang sama seperti screen sebelumnya)
import '../../../pending_assesment/presentation/view_model/log_practice_detail_view_model.dart';
import '../../../pending_assesment/model/log_practice_detail_response_model.dart';

// (opsional) kalau kamu mau tetap pakai tampilan picker existing,
// kita import komponen ini, tapi kita set sebagai read-only dan hanya 1 pilihan.
import '../../../../../shared/common_widgets/new_custom_procedure.dart';
import '../../../../../shared/common_widgets/new_custom_procedure.dart' as pick;

class DetailPrecedureLogAssesment extends StatefulWidget {
  final int logId; // <-- ambil dari router
  const DetailPrecedureLogAssesment({super.key, required this.logId});

  @override
  State<DetailPrecedureLogAssesment> createState() =>
      _DetailPrecedureLogAssesmentState();
}

class _DetailPrecedureLogAssesmentState
    extends State<DetailPrecedureLogAssesment> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final TextEditingController dateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  final TextEditingController patientNameController = TextEditingController();
  final TextEditingController medicalRecordController = TextEditingController();
  final TextEditingController procedureSearchController =
      TextEditingController();
  final TextEditingController supervisorSearchController =
      TextEditingController();
  final TextEditingController selfReflectionController =
      TextEditingController();

  // Radio state (read-only, hanya untuk menampilkan)
  int _selectedComplexity = -1; // -1 kalau tidak ada
  int _selectedEntrustment = -1;

  bool _filledOnce =
      false; // supaya controller tidak diisi berulang saat rebuild

  // ===== Helpers =====
  String _fmtDate(DateTime? dt) {
    if (dt == null) return '-';
    String two(int v) => v.toString().padLeft(2, '0');
    return '${two(dt.day)}-${two(dt.month)}-${dt.year}';
  }

  String _fmtTime(DateTime? dt) {
    if (dt == null) return '-';
    String two(int v) => v.toString().padLeft(2, '0');
    return '${two(dt.hour)}:${two(dt.minute)}';
  }

  // ambil "nama" rating pertama berdasarkan type
  String _firstRatingNameByType(List<Rating>? ratings, String type) {
    if (ratings == null) return '';
    final found = ratings.firstWhere(
      (r) => (r.rate?.type ?? '').toLowerCase() == type.toLowerCase(),
      orElse: () => Rating.empty(),
    );
    return found.rate?.name ?? '';
  }

  // mapping ke index radio
  int _complexityIndex(String name) {
    final m = {'simple': 0, 'moderate': 1, 'complex': 2};
    return m[name.toLowerCase()] ?? -1;
  }

  int _entrustmentIndex(String name) {
    // sesuai label di UI (5 opsi)
    // Limited Participation, Direct Supervision, Indirect Supervision, Practice Ready, Can Teach
    final m = {
      'limited participation': 0,
      'limited participant': 0, // jaga-jaga variasi teks dari BE
      'direct supervision': 1,
      'indirect supervision': 2,
      'practice ready': 3,
      'can teach': 4,
    };
    return m[name.toLowerCase()] ?? -1;
  }

  void _fillControllersOnce(LogPracticeDetailDataResponse? d) {
    if (_filledOnce || d == null) return;

    final procedure =
        (d.tindakan?.nama ?? '').isNotEmpty
            ? d.tindakan!.nama!
            : (d.namaKegiatan ?? '');

    dateController.text = _fmtDate(d.tanggalWaktuLog);
    timeController.text = _fmtTime(d.tanggalWaktuLog);
    patientNameController.text =
        (d.patientName ?? '').isEmpty ? '-' : d.patientName!;
    medicalRecordController.text =
        (d.medicalRecordNumber ?? '').isEmpty ? '-' : d.medicalRecordNumber!;
    procedureSearchController.text = (procedure).isEmpty ? '-' : procedure;
    supervisorSearchController.text =
        (d.konsulen?.nama ?? '').isEmpty ? '-' : 'dr. ${d.konsulen!.nama!}';
    selfReflectionController.text =
        (d.selfReflection ?? '').trim().isEmpty
            ? '-'
            : d.selfReflection!.trim();

    // rating → radio index (read-only)
    final diffName =
        _firstRatingNameByType(d.rating, 'difficulty').isEmpty
            ? _firstRatingNameByType(d.rating, 'complexity')
            : _firstRatingNameByType(d.rating, 'difficulty');

    _selectedComplexity = _complexityIndex(diffName);
    _selectedEntrustment = _entrustmentIndex(
      _firstRatingNameByType(d.rating, 'entrustment'),
    );

    _filledOnce = true;
  }

  @override
  void dispose() {
    dateController.dispose();
    timeController.dispose();
    patientNameController.dispose();
    medicalRecordController.dispose();
    procedureSearchController.dispose();
    supervisorSearchController.dispose();
    selfReflectionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => LogPracticalDetailViewModel()..fetchDetail(widget.logId),
      child: Consumer<LogPracticalDetailViewModel>(
        builder: (context, vm, _) {
          if (vm.isLoading) {
            return Scaffold(
              appBar: AppBar(
                title: const Text('Procedure Log'),
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                centerTitle: true,
                elevation: 0,
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
              ),
              backgroundColor: Colors.white,
              body: const Center(child: CircularProgressIndicator()),
            );
          }

          if (vm.error != null) {
            return Scaffold(
              appBar: AppBar(
                title: const Text('Procedure Log'),
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                centerTitle: true,
                elevation: 0,
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
              ),
              backgroundColor: Colors.white,
              body: Center(
                child: Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Text(
                    vm.error!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              ),
            );
          }

          final d = vm.data.data;
          _fillControllersOnce(d); // isi controller sekali

          // nilai yang akan dipakai untuk “picker” read-only
          final selectedProcedureName = procedureSearchController.text;
          final selectedProcedureId = d?.tindakan?.id ?? 0;

          return Scaffold(
            appBar: AppBar(
              title: const Text('Procedure Log'),
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.of(context).pop(),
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
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 14),

                      // Date
                      _Label('Date'),
                      SizedBox(height: 4),
                      CustomFormField(
                        controller: dateController,
                        borderCOlor: AppColors.textInputBorder,
                        fillColor: AppColors.textInputFill,
                        isRead: true,
                        hintText: "Select date",
                        suffixIcon: const Icon(Icons.calendar_today),
                      ),
                      SizedBox(height: 20),

                      // Time
                      _Label('Time'),
                      SizedBox(height: 4),
                      CustomFormField(
                        controller: timeController,
                        borderCOlor: AppColors.textInputBorder,
                        fillColor: AppColors.textInputFill,
                        isRead: true,
                        hintText: "Select time",
                        suffixIcon: const Icon(Icons.access_time),
                      ),
                      SizedBox(height: 20),

                      // Patient Name
                      _Label('Patient Name'),
                      SizedBox(height: 4),
                      CustomFormField(
                        controller: patientNameController,
                        borderCOlor: AppColors.textInputBorder,
                        fillColor: AppColors.textInputFill,
                        hintText: "Enter patient name",
                        isRead: true,
                        suffixIcon: const Icon(Icons.people),
                      ),
                      SizedBox(height: 20),

                      // Medical Record Number
                      _Label('Medical Record Number'),
                      SizedBox(height: 4),
                      CustomFormField(
                        controller: medicalRecordController,
                        borderCOlor: AppColors.textInputBorder,
                        fillColor: AppColors.textInputFill,
                        hintText: "Record number",
                        isRead: true,
                      ),
                      SizedBox(height: 20),

                      // Procedure Performed (pakai picker tapi read-only,
                      // dan hanya satu item = prosedur yang dipilih dari BE)
                      _Label('Choose Procedure Performed'),
                      SizedBox(height: 4),
                      AbsorbPointer(
                        child: NewCustomProcedure(
                          title: "Select Procedure",
                          items: [
                            pick.Procedure(
                              id: selectedProcedureId,
                              nama:
                                  selectedProcedureName.isEmpty
                                      ? '-'
                                      : selectedProcedureName,
                            ),
                          ],
                          value: pick.Procedure(
                            id: selectedProcedureId,
                            nama:
                                selectedProcedureName.isEmpty
                                    ? '-'
                                    : selectedProcedureName,
                          ),
                          inputDecoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            fillColor: AppColors.textInputFill,
                            filled: true,
                          ),
                          selectedProcedureText: selectedProcedureName,
                          validator: (_) => null,
                          onSelect: (_) {},
                        ),
                      ),

                      SizedBox(height: 22),

                      // Level of complexity (read-only radio)
                      _Label('Level of Complexity'),
                      SizedBox(height: 8),
                      // Level of Complexity (read-only, horizontal)
                      SizedBox(
                        height: 70,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          shrinkWrap: true,
                          physics: const BouncingScrollPhysics(),
                          itemCount: 3,
                          separatorBuilder:
                              (_, __) => const SizedBox(width: 10),
                          itemBuilder: (context, idx) {
                            const labels = ['Simple', 'Moderate', 'Complex'];

                            return SizedBox(
                              width: 180, // <= pastikan ada ruang scroll
                              child: Card(
                                color: AppColors.cardRadioUnSelect,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: AbsorbPointer(
                                  // <= SERAP pointer di dalam item, bukan ListView
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 8,
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Radio<int>(
                                          value: idx,
                                          groupValue: _selectedComplexity,
                                          onChanged: null, // tetap nonaktif
                                        ),
                                        Text(
                                          labels[idx],
                                          style: const TextStyle(fontSize: 13),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      SizedBox(height: 22),

                      // Entrustment Level (read-only, horizontal)
                      _Label('Entrusment Level'),
                      SizedBox(height: 8),
                      SizedBox(
                        height: 70,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          shrinkWrap: true,
                          physics: const BouncingScrollPhysics(),
                          itemCount: 5,
                          separatorBuilder:
                              (_, __) => const SizedBox(width: 10),
                          itemBuilder: (context, idx) {
                            const labels = [
                              'Limited Participation',
                              'Direct Supervision',
                              'Indirect Supervision',
                              'Practice Ready',
                              'Can Teach',
                            ];

                            return SizedBox(
                              width:
                                  220, // <= buat cukup lebar supaya bisa di-swipe
                              child: Card(
                                color: AppColors.cardRadioUnSelect,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: AbsorbPointer(
                                  // <= serap pointer di level item
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 8,
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Radio<int>(
                                          value: idx,
                                          groupValue: _selectedEntrustment,
                                          onChanged: null,
                                        ),
                                        Flexible(
                                          child: Text(
                                            labels[idx],
                                            style: const TextStyle(
                                              fontSize: 13,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: 1,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      SizedBox(height: 22),

                      // Supervisor Name
                      _Label('Supervisor Name'),
                      SizedBox(height: 4),
                      AbsorbPointer(
                        child: CustomFormField(
                          controller: supervisorSearchController,
                          borderCOlor: AppColors.textInputBorder,
                          fillColor: AppColors.textInputFill,
                          hintText: 'Search supervisor',
                          isRead: true,
                          prefixIcon: const Icon(Icons.search),
                        ),
                      ),

                      SizedBox(height: 20),

                      // Self Reflection
                      _Label('Self Reflection'),
                      SizedBox(height: 4),
                      CustomFormField(
                        controller: selfReflectionController,
                        borderCOlor: AppColors.textInputBorder,
                        fillColor: AppColors.textInputFill,
                        hintText: "Write your reflection...",
                        maxline: 4,
                        isRead: true,
                      ),

                      SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _Label extends StatelessWidget {
  final String text;
  const _Label(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp),
    );
  }
}
