import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'package:urolog/database/model/procedure/procedure_group_action_request_model.dart';
import 'package:urolog/features/ppds/epa_assessment/data/services/procedure_group_action_api.dart';
import 'package:urolog/features/ppds/epa_assessment/model/procedure_group_action_response_model.dart';
import 'package:urolog/gen/colors.gen.dart';
import 'package:urolog/shared/common_widgets/custom_form_field.dart';

import '../../../../../shared/common_widgets/new_custom_procedure.dart';
import '../../../../../shared/common_widgets/new_custom_procedure.dart' as pick;

import 'package:urolog/features/ppds/pending_assesment/model/log_practice_detail_response_model.dart';

import '../../../../ppds/pending_assesment/presentation/view_model/log_practice_detail_view_model.dart';

class FilledEpaScreen extends StatefulWidget {
  final int logId; // <— terima id log supaya datanya sama dgn detail screen

  const FilledEpaScreen({super.key, required this.logId});

  @override
  State<FilledEpaScreen> createState() => _FilledEpaScreenState();
}

class _FilledEpaScreenState extends State<FilledEpaScreen> {
  final _formKey = GlobalKey<FormState>();

  List<DataProcedureGroup> _groups = [];
  int? _selectedGroupIdx;
  List<ProcedureAction> _currentTindakan = [];
  ProcedureAction? _selectedTindakan;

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

  // rating state
  int _selectedComplexity = 0;
  int _selectedEntrustment = 0;

  bool _appliedFromVm = false; // supaya set controller dari VM hanya sekali

  @override
  void initState() {
    super.initState();
    _loadGroups(); // load daftar group & tindakan (seperti semula)
  }

  // ====== UTIL MAPPING & FORMAT ======
  String _two(int v) => v.toString().padLeft(2, '0');

  void _applyFromDetail(LogPracticeDetailDataResponse? d) {
    if (_appliedFromVm || d == null) return;

    // Tanggal & waktu (yyyy-MM-dd, HH:mm)
    if (d.tanggalWaktuLog != null) {
      final dt = d.tanggalWaktuLog!;
      dateController.text = "${dt.year}-${_two(dt.month)}-${_two(dt.day)}";
      timeController.text = "${_two(dt.hour)}:${_two(dt.minute)}";
    } else {
      dateController.text = '';
      timeController.text = '';
    }

    // Pasien, Rekam Medis, Prosedur, Supervisor, Self Reflection
    patientNameController.text =
        d.mahasiswaPraktik?.mahasiswa?.nama ??
        ''; // kalau ada nama pasien spesifik ganti sesuai BE
    medicalRecordController.text = d.medicalRecordNumber ?? '';
    procedureSearchController.text = d.tindakan?.nama ?? d.namaKegiatan ?? '';
    supervisorSearchController.text = d.konsulen?.nama ?? '';
    selfReflectionController.text = d.selfReflection ?? '';

    // Mapping rating (ambil "name" lalu cocokan ke label)
    final complexityName =
        _firstRatingNameByType(d.rating, 'difficulty') == '-'
            ? _firstRatingNameByType(d.rating, 'complexity')
            : _firstRatingNameByType(d.rating, 'difficulty');
    final entrustmentName = _firstRatingNameByType(d.rating, 'entrustment');

    _selectedComplexity = _complexityIndexByName(complexityName);
    _selectedEntrustment = _entrustmentIndexByName(entrustmentName);

    _appliedFromVm = true;
  }

  String _firstRatingNameByType(List<Rating>? ratings, String type) {
    if (ratings == null) return '-';
    final found = ratings.firstWhere(
      (r) => (r.rate?.type ?? '').toLowerCase() == type.toLowerCase(),
      orElse: () => Rating.empty(),
    );
    final nm = (found.rate?.name ?? '').trim();
    return nm.isEmpty ? '-' : nm;
  }

  // label referensi (UI tidak diubah)
  static const List<String> _complexityLabels = [
    'Simple',
    'Moderate',
    'Complex',
  ];

  static const List<String> _entrustmentLabels = [
    'Limited Participation',
    'Direct Supervision',
    'Indirect Supervision',
    'Practice Ready',
    'Can Teach',
  ];

  int _complexityIndexByName(String name) {
    if (name.isEmpty || name == '-') return 0;
    final idx = _complexityLabels.indexWhere(
      (e) => e.toLowerCase() == name.toLowerCase(),
    );
    return idx >= 0 ? idx : 0;
  }

  int _entrustmentIndexByName(String name) {
    if (name.isEmpty || name == '-') return 0;
    final idx = _entrustmentLabels.indexWhere(
      (e) => e.toLowerCase() == name.toLowerCase(),
    );
    return idx >= 0 ? idx : 0;
  }

  // ====== LOAD GROUPS (seperti semula) ======
  void _loadGroups() async {
    final req = ProcedureGroupActionRequestModel(
      showRelatedData: true,
      excludeColumn: const ['desc', 'tindakan.group_id'],
    );
    final res = await ProcedureGroupActionApi.instance.call(req);
    if (!mounted) return;
    setState(() {
      _groups = res.data;
      if (_groups.isNotEmpty) {
        _selectedGroupIdx = 0;
        _currentTindakan = _groups.first.tindakan;
      }
    });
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
    // === Konsumsi VM sama seperti ApproveEpaAssessmentFeedbackScreen ===
    return ChangeNotifierProvider(
      create: (_) => LogPracticalDetailViewModel()..fetchDetail(widget.logId),
      child: Consumer<LogPracticalDetailViewModel>(
        builder: (context, vm, _) {
          if (vm.isLoading) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          if (vm.error != null) {
            return Scaffold(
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

          final detail = vm.data.data; // dari BE
          _applyFromDetail(detail); // isi controller & rating sekali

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

                      // === Date ===
                      Text(
                        "Date",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                        ),
                      ),
                      SizedBox(height: 4),
                      CustomFormField(
                        controller: dateController,
                        borderCOlor: AppColors.textInputBorder,
                        fillColor: AppColors.textInputFill,
                        isRead: true,
                        hintText: "Select date",
                        suffixIcon: const Icon(Icons.calendar_today),
                        validator:
                            (v) =>
                                (v == null || v.isEmpty)
                                    ? "Date required"
                                    : null,
                      ),
                      SizedBox(height: 20),

                      // === Time ===
                      Text(
                        "Time",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                        ),
                      ),
                      SizedBox(height: 4),
                      CustomFormField(
                        controller: timeController,
                        borderCOlor: AppColors.textInputBorder,
                        fillColor: AppColors.textInputFill,
                        isRead: true,
                        hintText: "Select time",
                        suffixIcon: const Icon(Icons.access_time),
                        validator:
                            (v) =>
                                (v == null || v.isEmpty)
                                    ? "Time required"
                                    : null,
                      ),
                      SizedBox(height: 20),

                      // === Patient Name ===
                      Text(
                        "Patient Name",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                        ),
                      ),
                      SizedBox(height: 4),
                      CustomFormField(
                        controller: patientNameController,
                        borderCOlor: AppColors.textInputBorder,
                        fillColor: AppColors.textInputFill,
                        hintText: "Enter patient name",
                        isRead: true,
                        suffixIcon: const Icon(Icons.people),
                        validator:
                            (v) => (v == null || v.isEmpty) ? "Required" : null,
                      ),
                      SizedBox(height: 20),

                      // === Medical Record Number ===
                      Text(
                        "Medical Record Number",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                        ),
                      ),
                      SizedBox(height: 4),
                      CustomFormField(
                        controller: medicalRecordController,
                        borderCOlor: AppColors.textInputBorder,
                        fillColor: AppColors.textInputFill,
                        hintText: "Record number",
                        isRead: true,
                        validator:
                            (v) => (v == null || v.isEmpty) ? "Required" : null,
                      ),
                      SizedBox(height: 20),

                      // === Procedure Performed ===
                      Text(
                        "Choose Procedure Performed",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                        ),
                      ),
                      SizedBox(height: 4),
                      NewCustomProcedure(
                        key: ValueKey(_selectedGroupIdx),
                        title: "Select Procedure",
                        items:
                            _currentTindakan
                                .map(
                                  (t) => pick.Procedure(id: t.id, nama: t.nama),
                                )
                                .toList(),
                        value:
                            _selectedTindakan == null
                                ? null
                                : pick.Procedure(
                                  id: _selectedTindakan!.id,
                                  nama: _selectedTindakan!.nama,
                                ),
                        inputDecoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          fillColor: AppColors.textInputFill,
                          filled: true,
                        ),
                        validator:
                            (s) =>
                                (s == null || s.trim().isEmpty)
                                    ? 'Required'
                                    : null,
                        selectedProcedureText: procedureSearchController.text,
                        onSelect: (p) {
                          final picked = _currentTindakan.firstWhere(
                            (t) => t.id == p.id,
                          );
                          setState(() => _selectedTindakan = picked);
                          procedureSearchController.text = p.nama;
                        },
                      ),

                      SizedBox(height: 20),

                      // === Card list group (horizontal) ===
                      SizedBox(
                        height: 120,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: _groups.length,
                          separatorBuilder:
                              (_, __) => const SizedBox(width: 14),
                          itemBuilder: (context, idx) {
                            final g = _groups[idx];
                            final isSelected = _selectedGroupIdx == idx;

                            return SizedBox(
                              width: 110,
                              child: InkWell(
                                borderRadius: BorderRadius.circular(12),
                                onTap: () {
                                  setState(() {
                                    _selectedGroupIdx = idx;
                                    _currentTindakan = g.tindakan;
                                    _selectedTindakan = null;
                                    procedureSearchController.clear();
                                  });
                                },
                                child: Card(
                                  color:
                                      isSelected
                                          ? AppColors.textInputFill
                                          : Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    side:
                                        isSelected
                                            ? BorderSide(
                                              color: AppColors.textInputBorder,
                                              width: 2,
                                            )
                                            : BorderSide.none,
                                  ),
                                  child: Column(
                                    children: [
                                      Expanded(
                                        child: ClipRRect(
                                          borderRadius:
                                              const BorderRadius.vertical(
                                                top: Radius.circular(12),
                                              ),
                                          child: Image.network(
                                            g.image,
                                            width: 110,
                                            height: 70,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        width: double.infinity,
                                        padding: const EdgeInsets.all(6),
                                        child: Text(
                                          g.nama,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight:
                                                isSelected
                                                    ? FontWeight.bold
                                                    : FontWeight.normal,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      SizedBox(height: 22),

                      // === Level of Complexity ===
                      Text(
                        "Level of Complexity",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                        ),
                      ),
                      SizedBox(height: 8),
                      SizedBox(
                        height: 70,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: _complexityLabels.length,
                          separatorBuilder:
                              (_, __) => const SizedBox(width: 10),
                          itemBuilder: (context, idx) {
                            return Card(
                              color: AppColors.cardRadioUnSelect,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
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
                                      onChanged:
                                          null, // disabled (UI tidak diubah)
                                    ),
                                    Text(
                                      _complexityLabels[idx],
                                      style: const TextStyle(fontSize: 13),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      SizedBox(height: 22),

                      // === Entrustment Level ===
                      Text(
                        "Entrustment Level",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                        ),
                      ),
                      SizedBox(height: 8),
                      SizedBox(
                        height: 70,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: _entrustmentLabels.length,
                          separatorBuilder:
                              (_, __) => const SizedBox(width: 10),
                          itemBuilder: (context, idx) {
                            return Card(
                              color: AppColors.cardRadioUnSelect,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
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
                                      onChanged:
                                          null, // disabled (UI tidak diubah)
                                    ),
                                    Text(
                                      _entrustmentLabels[idx],
                                      style: const TextStyle(fontSize: 13),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      SizedBox(height: 22),

                      // === Supervisor Name ===
                      Text(
                        "Supervisor Name",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                        ),
                      ),
                      SizedBox(height: 4),
                      AbsorbPointer(
                        child: CustomFormField(
                          controller: supervisorSearchController,
                          borderCOlor: AppColors.textInputBorder,
                          fillColor: AppColors.textInputFill,
                          hintText: 'Search supervisor',
                          isRead: true,
                          validator:
                              (s) =>
                                  (s == null || s.trim().isEmpty)
                                      ? 'Required'
                                      : null,
                          prefixIcon: const Icon(Icons.search),
                        ),
                      ),

                      SizedBox(height: 20),

                      // === Self Reflection ===
                      Text(
                        "Self Reflection",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                        ),
                      ),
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
