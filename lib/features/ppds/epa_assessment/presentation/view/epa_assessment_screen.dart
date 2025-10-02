import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/features/ppds/epa_assessment/model/procedure_group_action_response_model.dart';
import 'package:urolog/gen/colors.gen.dart';
import 'package:urolog/shared/common_widgets/custom_form_field.dart';
import 'package:urolog/shared/common_widgets/new_custom_procedure.dart';
import 'package:urolog/shared/widgets/custom_app_bar.dart';
import '../../../../../app/constants/app_constants.dart';
import '../../../../../shared/common_widgets/new_custom_procedure.dart' as pick;

import '../../../../../database/model/procedure/create_procedure_log_request_model.dart';
import '../../../../../utils/di.dart';
import '../../../notifikasi/presentation/view_model/notifcation_view_model.dart';
import '../../model/level_of_complexity_response_model.dart';
import '../view_model/epa_assesment_view_model.dart';

class EpaAssessmentScreen extends StatefulWidget {
  const EpaAssessmentScreen({super.key});

  @override
  State<EpaAssessmentScreen> createState() => _EpaAssessmentScreenState();
}

class _EpaAssessmentScreenState extends State<EpaAssessmentScreen> {
  final _formKey = GlobalKey<FormState>();

  int? _selectedKonsulenId;
  List<DataProcedureGroup> _groups = [];
  int? _selectedGroupIdx;
  List<ProcedureAction> _currentTindakan = [];
  ProcedureAction? _selectedTindakan;

  List<DataLevelOfComplexity> _complexityItems = [];
  DataLevelOfComplexity? _selectedComplexityItem;
  List<DataLevelOfComplexity> _entrustmentItems = [];
  DataLevelOfComplexity? _selectedEntrustmentItem;

  List<Map<String, String>> supervisorOptions = [];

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

  // Radio visual state (not used by VM)
  final int _selectedComplexity = 0;
  int _selectedEntrustment = 0;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final vm = context.read<EpaAssesmentViewModel>();
      final dynamic stored = await appData.read('kKeyMahasiswaID');
      final int? mahasiswaId =
          (stored is int) ? stored : int.tryParse('$stored');

      if (mahasiswaId == null) return;

      await vm.init(
        rumahSakitIdForKonsulen: '2',
        mahasiswaId: mahasiswaId,
        statusId: 7,
        perPage: 10,
      );
      _loadGroups();
      _loadKonsulen();
      _loadComplexityAndEntrustment();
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

  // ----------------- helpers: get from VM -----------------
  void _loadGroups() {
    final vm = context.read<EpaAssesmentViewModel>();
    final groups = vm.groups?.data ?? <DataProcedureGroup>[];

    if (!mounted) return;
    setState(() {
      _groups = groups;
      if (_groups.isNotEmpty) {
        _selectedGroupIdx = _selectedGroupIdx ?? 0;
        _currentTindakan = _groups[_selectedGroupIdx!].tindakan;
      } else {
        _selectedGroupIdx = null;
        _currentTindakan = const <ProcedureAction>[];
      }
    });
  }

  void _loadKonsulen() {
    final vm = context.read<EpaAssesmentViewModel>();
    final konsulenResp = vm.konsulens;

    if (!mounted) return;
    if (konsulenResp == null || konsulenResp.data.isEmpty) {
      setState(() {
        supervisorOptions = [];
        _selectedKonsulenId = null;
        supervisorSearchController.clear();
      });
      return;
    }

    setState(() {
      supervisorOptions =
          konsulenResp.data
              .map((k) => {"value": k.id.toString(), "label": k.nama})
              .toList();

      if (supervisorOptions.isNotEmpty) {
        supervisorSearchController.text = supervisorOptions.first['label']!;
        _selectedKonsulenId = int.tryParse(supervisorOptions.first['value']!);
      } else {
        supervisorSearchController.clear();
        _selectedKonsulenId = null;
      }
    });
  }

  void _loadComplexityAndEntrustment() {
    final vm = context.read<EpaAssesmentViewModel>();
    final diffResp = vm.levelsDifficulty;
    final entrResp = vm.levelsEntrustment;

    if (!mounted) return;
    if (diffResp == null || entrResp == null) {
      setState(() {
        _complexityItems = [];
        _entrustmentItems = [];
        _selectedComplexityItem = null;
        _selectedEntrustmentItem = null;
      });
      return;
    }

    int asNum(String s) => int.tryParse(s) ?? 0;
    final complexity = [...diffResp.data]
      ..sort((a, b) => asNum(a.order).compareTo(asNum(b.order)));
    final entrustment = [...entrResp.data]
      ..sort((a, b) => asNum(a.order).compareTo(asNum(b.order)));

    setState(() {
      _complexityItems = complexity;
      _entrustmentItems = entrustment;
      _selectedComplexityItem =
          _complexityItems.isNotEmpty ? _complexityItems.first : null;
      _selectedEntrustmentItem =
          _entrustmentItems.isNotEmpty ? _entrustmentItems.first : null;
    });
  }

  // ----------------- utils -----------------
  Future<void> _pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2022),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      dateController.text = DateFormat('yyyy-MM-dd').format(picked);
    }
  }

  Future<void> _pickTime() async {
    TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      timeController.text = picked.format(context);
    }
  }

  String _composeTimestamp() {
    final d = dateController.text.trim();
    final t = timeController.text.trim();

    DateTime? ts;
    try {
      final date = DateFormat('yyyy-MM-dd').parseStrict(d);
      try {
        final tm = DateFormat('HH:mm').parseStrict(t);
        ts = DateTime(date.year, date.month, date.day, tm.hour, tm.minute);
      } catch (_) {
        final tm = DateFormat('h:mm a').parseStrict(t);
        ts = DateTime(date.year, date.month, date.day, tm.hour, tm.minute);
      }
    } catch (_) {}

    ts ??= DateTime.now();
    return DateFormat('yyyy-MM-dd HH:mm:ss').format(ts);
  }

  Future<void> _showSearchDialog({
    required String title,
    required List<Map<String, String>> options,
    required TextEditingController controller,
    required void Function(Map<String, String>) onSelect,
  }) async {
    String searchValue = '';
    List<Map<String, String>> filtered = [...options];

    await showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (ctx, setState) {
            return AlertDialog(
              title: Text(title),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    autofocus: true,
                    decoration: const InputDecoration(
                      hintText: "Search...",
                      prefixIcon: Icon(Icons.search),
                    ),
                    onChanged: (value) {
                      setState(() {
                        searchValue = value;
                        filtered =
                            options
                                .where(
                                  (e) => (e['label'] ?? '')
                                      .toLowerCase()
                                      .contains(searchValue.toLowerCase()),
                                )
                                .toList();
                      });
                    },
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.maxFinite,
                    height: 200,
                    child:
                        filtered.isEmpty
                            ? const Center(child: Text("No results"))
                            : ListView.builder(
                              itemCount: filtered.length,
                              itemBuilder: (_, idx) {
                                return ListTile(
                                  title: Text(filtered[idx]['label'] ?? ''),
                                  onTap: () {
                                    onSelect(filtered[idx]);
                                    Navigator.of(context).pop();
                                  },
                                );
                              },
                            ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _createProcedureLog() async {
    if (_selectedTindakan == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select a procedure.")),
      );
      return;
    }
    if (_selectedKonsulenId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select a supervisor.")),
      );
      return;
    }
    if (_selectedComplexityItem == null || _selectedEntrustmentItem == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please select both complexity and entrustment."),
        ),
      );
      return;
    }

    final timestamp = _composeTimestamp();
    final ratingIds = <int>[
      _selectedComplexityItem!.id,
      _selectedEntrustmentItem!.id,
    ];

    final req = CreateProcedureLogRequestModel(
      tindakanId: _selectedTindakan!.id,
      tanggalWaktuLog: timestamp,
      deskripsi:
          selfReflectionController.text.trim().isEmpty
              ? null
              : selfReflectionController.text.trim(),
      konsulenId: _selectedKonsulenId!,
      ratingId: ratingIds,
      medicalRecordNumber:
          medicalRecordController.text.trim().isEmpty
              ? null
              : medicalRecordController.text.trim(),
      patientName:
          patientNameController.text.trim().isEmpty
              ? null
              : patientNameController.text.trim(),
      selfReflection:
          selfReflectionController.text.trim().isEmpty
              ? null
              : selfReflectionController.text.trim(),
      mahasiswaPraktikId: null,
      namaKegiatan: null,
    );

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final vm = context.read<EpaAssesmentViewModel>();
      final res = await vm.submit(req);

      if (!mounted) return;
      Navigator.of(context).pop();

      if (res == null) {
        final msg = vm.error ?? 'Failed to create log.';
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(msg)));
        return;
      }

      if (res.status == 200 || res.status == 201) {
        await showDialog(
          context: context,
          barrierDismissible: false,
          builder:
              (_) => AlertDialog(
                title: const Text('Success'),
                content: Text(res.statusMessage),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      nav.toEpaProcedureLog();
                    },
                    child: const Text('OK'),
                  ),
                ],
              ),
        );
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(res.statusMessage)));
      }
    } catch (e) {
      if (!mounted) return;
      Navigator.of(context).pop();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to create log: $e')));
    }
  }

  // ----------------- BUILD -----------------
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => EpaAssesmentViewModel(),
      child: Builder(
        builder: (context) {
          final vm = context.watch<EpaAssesmentViewModel>();
          return Scaffold(
            appBar: CustomAppBar(
              title: 'New Procedure Log',
              onBackPressed: () => Navigator.of(context).pop(),
            ),
            backgroundColor: Colors.white,
            body: SafeArea(
              child:
                  vm.isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : _buildForm(),
            ),
          );
        },
      ),
    );
  }

  Widget _buildForm() {
    int? _getSelectedKonsulenUserId() {
      final vm = context.read<EpaAssesmentViewModel>();
      final list = vm.konsulens?.data ?? const [];

      try {
        final kons = list.firstWhere((k) => k.id == _selectedKonsulenId);
        final userIdStr = kons.userId.toString();
        return int.tryParse(userIdStr);
      } catch (_) {
        // not found
        return null;
      }
    }

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 0.h),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 14),
            Text(
              "Date",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp),
            ),
            SizedBox(height: 4),
            CustomFormField(
              controller: dateController,
              borderCOlor: AppColors.textInputBorder,
              fillColor: AppColors.textInputFill,
              isRead: true,
              hintText: "Select date",
              suffixIcon: IconButton(
                icon: const Icon(Icons.calendar_today),
                onPressed: _pickDate,
              ),
              validator:
                  (v) => (v == null || v.isEmpty) ? "Date required" : null,
            ),
            SizedBox(height: 20),
            Text(
              "Time",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp),
            ),
            SizedBox(height: 4),
            CustomFormField(
              controller: timeController,
              borderCOlor: AppColors.textInputBorder,
              fillColor: AppColors.textInputFill,
              isRead: true,
              hintText: "Select time",
              suffixIcon: IconButton(
                icon: const Icon(Icons.access_time),
                onPressed: _pickTime,
              ),
              validator:
                  (v) => (v == null || v.isEmpty) ? "Time required" : null,
            ),
            SizedBox(height: 20),
            Text(
              "Patient Name",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp),
            ),
            SizedBox(height: 4),
            CustomFormField(
              controller: patientNameController,
              borderCOlor: AppColors.textInputBorder,
              fillColor: AppColors.textInputFill,
              hintText: "Enter patient name",
              suffixIcon: const Icon(Icons.people),
              validator: (v) => (v == null || v.isEmpty) ? "Required" : null,
            ),
            SizedBox(height: 20),
            Text(
              "Medical Record Number",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp),
            ),
            SizedBox(height: 4),
            CustomFormField(
              controller: medicalRecordController,
              borderCOlor: AppColors.textInputBorder,
              fillColor: AppColors.textInputFill,
              hintText: "Record number",
              validator: (v) => (v == null || v.isEmpty) ? "Required" : null,
            ),
            SizedBox(height: 20),

            Text(
              "Choose Procedure Performed",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp),
            ),
            SizedBox(height: 4),

            SizedBox(
              height: 120,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _groups.length,
                separatorBuilder: (_, _) => const SizedBox(width: 14),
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
                            isSelected ? AppColors.textInputFill : Colors.white,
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
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(12),
                                ),
                                child: Image.network(
                                  g.image,
                                  width: 120,
                                  height: 100,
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
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 12,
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
            NewCustomProcedure(
              key: ValueKey(_selectedGroupIdx),
              title: "Select Procedure",
              items:
                  _currentTindakan
                      .map((t) => pick.Procedure(id: t.id, nama: t.nama))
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
                  (s) => (s == null || s.trim().isEmpty) ? 'Required' : null,
              selectedProcedureText: procedureSearchController.text,
              onSelect: (p) {
                final picked = _currentTindakan.firstWhere((t) => t.id == p.id);
                setState(() => _selectedTindakan = picked);
                procedureSearchController.text = p.nama;
              },
            ),

            SizedBox(height: 20),
            Text(
              "Level of Complexity",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp),
            ),
            SizedBox(height: 8),
            SizedBox(
              height: 70,
              child:
                  _complexityItems.isEmpty
                      ? const Center(child: Text("Loading..."))
                      : ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: _complexityItems.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 10),
                        itemBuilder: (context, idx) {
                          final item = _complexityItems[idx];
                          return GestureDetector(
                            onTap:
                                () => setState(
                                  () => _selectedComplexityItem = item,
                                ),
                            child: Card(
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
                                      value: item.id,
                                      groupValue: _selectedComplexityItem?.id,
                                      onChanged:
                                          (_) => setState(
                                            () =>
                                                _selectedComplexityItem = item,
                                          ),
                                    ),
                                    Text(
                                      item.name,
                                      style: const TextStyle(fontSize: 13),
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
            Text(
              "Entrustment Level",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp),
            ),
            SizedBox(height: 8),
            SizedBox(
              height: 70,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: 4,
                separatorBuilder: (_, _) => const SizedBox(width: 10),
                itemBuilder: (context, idx) {
                  final labels = [
                    'Limited Participation',
                    'Direct Supervision',
                    'Indirect Supervision',
                    'Practice Ready',
                    'Can Teach',
                  ];
                  return GestureDetector(
                    onTap: () => setState(() => _selectedEntrustment = idx),
                    child: Card(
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
                                  (v) =>
                                      setState(() => _selectedEntrustment = v!),
                            ),
                            Text(
                              labels[idx],
                              style: const TextStyle(fontSize: 13),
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
            Text(
              "Supervisor Name",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp),
            ),
            SizedBox(height: 4),
            GestureDetector(
              onTap:
                  () => _showSearchDialog(
                    title: "Select Supervisor",
                    options: supervisorOptions,
                    controller: supervisorSearchController,
                    onSelect: (selected) {
                      setState(() {
                        supervisorSearchController.text = selected['label']!;
                        _selectedKonsulenId = int.tryParse(selected['value']!);
                      });
                    },
                  ),
              child: AbsorbPointer(
                child: CustomFormField(
                  controller: supervisorSearchController,
                  borderCOlor: AppColors.textInputBorder,
                  fillColor: AppColors.textInputFill,
                  hintText: 'Search supervisor',
                  validator:
                      (s) =>
                          (s == null || s.trim().isEmpty) ? 'Required' : null,
                  prefixIcon: const Icon(Icons.search),
                ),
              ),
            ),

            SizedBox(height: 20),
            Text(
              "Self Reflection",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp),
            ),
            SizedBox(height: 4),
            CustomFormField(
              controller: selfReflectionController,
              borderCOlor: AppColors.textInputBorder,
              fillColor: AppColors.textInputFill,
              hintText: "Write your reflection...",
              maxline: 4,
            ),
            SizedBox(height: 30),

            Center(
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    if (_formKey.currentState?.validate() == true) {
                      final confirmed = await showDialog<bool>(
                        context: context,
                        barrierDismissible: false,
                        builder:
                            (context) => AlertDialog(
                              title: const Text(
                                "Confirm Submission",
                                textAlign: TextAlign.center,
                              ),
                              content: const Text(
                                "Are you sure you want to continue?",
                                textAlign: TextAlign.center,
                              ),
                              actionsAlignment: MainAxisAlignment.center,
                              actions: [
                                TextButton(
                                  onPressed:
                                      () => Navigator.of(context).pop(false),
                                  child: const Text("Back"),
                                ),
                                ElevatedButton(
                                  onPressed:
                                      () => Navigator.of(context).pop(true),
                                  child: const Text("Send"),
                                ),
                              ],
                            ),
                      );
                      if (confirmed == true) {
                        final notifVm =
                            context.read<NotificationPushMessageViewModel>();
                        final receiverId = _getSelectedKonsulenUserId();
                        final studentName =
                            (appData.read(kKeyName) as String?) ?? 'Student';
                        await notifVm.send(
                          title: 'New procedure log',
                          body:
                              '$studentName has created a procedure log for you 👋',
                          userId: receiverId ?? 0,
                        );

                        await _createProcedureLog();
                      }
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(32),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  child: const Text("Continue"),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
