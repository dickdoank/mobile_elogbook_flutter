import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:rxdart/subjects.dart';
import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/database/model/procedure/procedure_group_action_request_model.dart';
import 'package:urolog/features/ppds/epa_assessment/data/services/procedure_group_action_api.dart';
import 'package:urolog/features/ppds/epa_assessment/model/procedure_group_action_response_model.dart';
import 'package:urolog/gen/colors.gen.dart';
import 'package:urolog/shared/common_widgets/custom_form_field.dart';
import 'package:urolog/shared/common_widgets/new_custom_procedure.dart';
import 'package:urolog/shared/widgets/custom_app_bar.dart';

import '../../../../../database/model/konsulen/konsulen_reqyest_model.dart';
import '../../../../../database/model/procedure/create_procedure_log_request_model.dart';
import '../../../../../shared/common_widgets/new_custom_procedure.dart' as pick;
import '../../data/repositories/level_of_complexity_rx.dart';
import '../../data/services/create_procedure_log_api.dart';
import '../../data/services/konsulen_api.dart';
import '../../model/create_procedure_log_response_model.dart' as cpl;
import '../../model/level_of_complexity_response_model.dart';

class EpaAssessmentScreen extends StatefulWidget {
  const EpaAssessmentScreen({super.key});

  @override
  State<EpaAssessmentScreen> createState() => _EpaAssessmentScreenState();
}

class _EpaAssessmentScreenState extends State<EpaAssessmentScreen> {
  final _formKey = GlobalKey<FormState>();
  // final List<DataKonsulenResponse> _konsulens = [];
  int? _selectedKonsulenId;
  List<DataProcedureGroup> _groups = [];
  int? _selectedGroupIdx;
  List<ProcedureAction> _currentTindakan = [];
  ProcedureAction? _selectedTindakan;
  List<DataLevelOfComplexity> _complexityItems = [];
  DataLevelOfComplexity? _selectedComplexityItem;
  // DataKonsulenResponse? _selectedKonsulen;
  // final bool _loadingKonsulen = false;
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

  // Sample data (Replace with real data connection as needed)
  final List<Map<String, String>> procedureOptions = [
    {'id': '1', 'label': 'Appendectomy'},
    {'id': '2', 'label': 'Cystoscopy'},
    {'id': '3', 'label': 'Vasectomy'},
    {'id': '4', 'label': 'Nephrectomy'},
  ];

  // State for complexity & entrustment (radio lists)
  final int _selectedComplexity = 0;
  int _selectedEntrustment = 0;

  // Card list with images

  @override
  void initState() {
    super.initState();
    _loadComplexityAndEntrustment();
    _loadGroups();
    _loadKonsulen();
  }

  // Date and time pick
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

  void _loadGroups() async {
    final req = ProcedureGroupActionRequestModel(
      showRelatedData: true,
      excludeColumn: const ['desc', 'tindakan.group_id'],
    );
    final res = await ProcedureGroupActionApi.instance.call(req);
    setState(() {
      _groups = res.data;
      if (_groups.isNotEmpty) {
        _selectedGroupIdx = 0;
        _currentTindakan = _groups.first.tindakan;
      }
    });
  }

  Future<void> _loadKonsulen() async {
    try {
      final resp = await KonsulenApi.instance.call(
        KonsulenRequestModel(
          showRelatedData: false,
          filterData: true,
          keyName: "rumahSakits.id",
          keyOperator: "=",
          keyValue: "2",
          orderBy: "id",
          orderType: "asc",
        ),
      );

      if (!mounted) return;

      setState(() {
        supervisorOptions =
            resp.data
                .map((k) => {"value": k.id.toString(), "label": k.nama})
                .toList();

        // set default selection
        if (supervisorOptions.isNotEmpty) {
          supervisorSearchController.text = supervisorOptions.first['label']!;
          _selectedKonsulenId = int.tryParse(supervisorOptions.first['value']!);
        }
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Gagal memuat konsulen: $e")));
    }
  }

  Future<void> _loadComplexityAndEntrustment() async {
    final rx = LevelOfComplexityRx(
      empty: LevelOfComplexityResponse(
        status: 0,
        statusMessage: '',
        dataCount: 0,
        data: [],
      ),
      dataFetcher: BehaviorSubject<LevelOfComplexityResponse>(),
    );

    try {
      final LevelOfComplexityResponse complexityResp = await rx.call(
        keyValue: "difficulty",
      );
      final LevelOfComplexityResponse entrustmentResp = await rx.call(
        keyValue: "entrustment",
      );

      int num(String s) => int.tryParse(s) ?? 0;
      complexityResp.data.sort((a, b) => num(a.order).compareTo(num(b.order)));
      entrustmentResp.data.sort((a, b) => num(a.order).compareTo(num(b.order)));

      setState(() {
        _complexityItems = complexityResp.data;
        _entrustmentItems = entrustmentResp.data;

        _selectedComplexityItem =
            _complexityItems.isNotEmpty ? _complexityItems.first : null;
        _selectedEntrustmentItem =
            _entrustmentItems.isNotEmpty ? _entrustmentItems.first : null;
      });
    } catch (e) {
      // TODO: tampilkan snackbar/toast
      // debugPrint(e.toString());
    }
  }

  String _composeTimestamp() {
    final d = dateController.text.trim(); // ex: 2025-05-05
    final t = timeController.text.trim(); // ex: 09:30 atau 9:30 AM

    // Coba 24 jam dulu
    DateTime? ts;
    try {
      final date = DateFormat('yyyy-MM-dd').parseStrict(d);
      try {
        final tm = DateFormat('HH:mm').parseStrict(t);
        ts = DateTime(date.year, date.month, date.day, tm.hour, tm.minute);
      } catch (_) {
        // fallback 12-jam: 9:30 AM/PM
        final tm = DateFormat('h:mm a').parseStrict(t);
        ts = DateTime(date.year, date.month, date.day, tm.hour, tm.minute);
      }
    } catch (_) {}

    ts ??= DateTime.now();
    return DateFormat('yyyy-MM-dd HH:mm:ss').format(ts);
  }

  Future<void> _createProcedureLog() async {
    // Validasi minimal
    if (_selectedTindakan == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Silakan pilih tindakan.")));
      return;
    }
    if (_selectedKonsulenId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Silakan pilih supervisor.")),
      );
      return;
    }
    if (_selectedComplexityItem == null || _selectedEntrustmentItem == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Silakan pilih complexity & entrustment."),
        ),
      );
      return;
    }

    final timestamp = _composeTimestamp();

    // Map rating: difficulty + entrustment → rating_id[]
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
      mahasiswaPraktikId: null, // isi jika memang ada ID praktik
      namaKegiatan: null, // isi kalau mau override nama kegiatan
    );

    // (opsional) tampilkan loading sederhana
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final cpl.CreateProcedureLogResponseModel res =
          await CreateProcedureLogApi.instance.call(req);

      if (!mounted) return;
      Navigator.of(context).pop(); // tutup loading

      // Cek status dari BE
      if (res.status == 200 || res.status == 201) {
        // Berhasil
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
                      Navigator.of(context).pop(); // tutup dialog success
                      nav.toEpaProcedureLog(); // navigasi sesuai flow-mu
                    },
                    child: const Text('OK'),
                  ),
                ],
              ),
        );
      } else {
        // Gagal dari sisi BE (status bukan 200/201)
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(res.statusMessage)));
      }
    } catch (e) {
      if (!mounted) return;
      Navigator.of(context).pop(); // tutup loading
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Gagal membuat log: $e')));
    }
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
                    decoration: InputDecoration(
                      hintText: "Find ...",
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
                  SizedBox(height: 14),
                  SizedBox(
                    width: double.maxFinite,
                    height: 200,
                    child:
                        filtered.isEmpty
                            ? Center(child: Text("No results"))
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
    return Scaffold(
      appBar: CustomAppBar(
        title: 'New Procedure Log',
        onBackPressed: () {
          // Custom back action or fallback to Navigator.pop()
          Navigator.of(context).pop();
        },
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
                  suffixIcon: IconButton(
                    icon: Icon(Icons.calendar_today),
                    onPressed: _pickDate,
                  ),
                  validator:
                      (v) => (v == null || v.isEmpty) ? "Date required" : null,
                ),
                SizedBox(height: 20),
                // Time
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
                  suffixIcon: IconButton(
                    icon: Icon(Icons.access_time),
                    onPressed: _pickTime,
                  ),
                  validator:
                      (v) => (v == null || v.isEmpty) ? "Time required" : null,
                ),
                SizedBox(height: 20),
                // Patient Name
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
                  suffixIcon: Icon(Icons.people),
                  validator:
                      (v) => (v == null || v.isEmpty) ? "Required" : null,
                ),
                SizedBox(height: 20),
                // Medical Record Number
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
                  validator:
                      (v) => (v == null || v.isEmpty) ? "Required" : null,
                ),
                SizedBox(height: 20),

                // Procedure Performed
                Text(
                  "Choose Procedure Performed",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14.sp,
                  ),
                ),
                SizedBox(height: 4),

                // Card list: image+text (horizontal)
                SizedBox(
                  height: 120,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _groups.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 14),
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
                      (s) =>
                          (s == null || s.trim().isEmpty) ? 'Required' : null,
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
                // Level of complexity
                Text(
                  "Level Of Complexity",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14.sp,
                  ),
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
                            separatorBuilder:
                                (_, __) => const SizedBox(width: 10),
                            itemBuilder: (context, idx) {
                              final item = _complexityItems[idx];
                              final isSelected =
                                  _selectedComplexityItem?.id == item.id;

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
                                          groupValue:
                                              _selectedComplexityItem?.id,
                                          onChanged:
                                              (_) => setState(
                                                () =>
                                                    _selectedComplexityItem =
                                                        item,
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
                // Entrusment Level
                Text(
                  "Entrusment Level",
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
                    itemCount: 4,
                    separatorBuilder: (_, __) => SizedBox(width: 10),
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
                          color:
                              _selectedEntrustment == idx
                                  ? AppColors.cardRadioUnSelect
                                  : AppColors.cardRadioUnSelect,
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
                                      (v) => setState(
                                        () => _selectedEntrustment = v!,
                                      ),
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
                // Supervisor Name
                Text(
                  "Supervisor Name",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14.sp,
                  ),
                ),
                SizedBox(height: 4),
                GestureDetector(
                  onTap:
                      () => _showSearchDialog(
                        title: "Select Supervisor",
                        options: supervisorOptions, // ✅ sudah keisi dari API
                        controller: supervisorSearchController,
                        onSelect:
                            (selected) => setState(
                              () =>
                                  supervisorSearchController.text =
                                      selected['label']!,
                            ),
                      ),
                  child: AbsorbPointer(
                    child: CustomFormField(
                      controller: supervisorSearchController,
                      borderCOlor: AppColors.textInputBorder,
                      fillColor: AppColors.textInputFill,
                      hintText: 'Search supervisor',
                      validator:
                          (s) =>
                              (s == null || s.trim().isEmpty)
                                  ? 'Required'
                                  : null,
                      prefixIcon: Icon(Icons.search),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                // Self Reflection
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
                  // No validator here, so it's optional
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
                            barrierDismissible:
                                false, // Prevents tap outside to dismiss
                            builder:
                                (context) => WillPopScope(
                                  onWillPop:
                                      () async =>
                                          false, // Disable back button as well if needed
                                  child: AlertDialog(
                                    titlePadding: const EdgeInsets.fromLTRB(
                                      8,
                                      32,
                                      8,
                                      8,
                                    ),
                                    contentPadding: const EdgeInsets.fromLTRB(
                                      8,
                                      0,
                                      8,
                                      8,
                                    ),
                                    actionsAlignment: MainAxisAlignment.center,
                                    actionsPadding: const EdgeInsets.symmetric(
                                      vertical: 20,
                                    ),
                                    title: Text(
                                      "Confirm Submission",
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 19,
                                        height: 1.3,
                                      ),
                                    ),
                                    content: Text(
                                      "Are you sure you want to continue?",
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontSize: 15,
                                        height: 1.5,
                                      ),
                                    ),
                                    actions: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          SizedBox(
                                            width: 100,
                                            height: 40,
                                            child: OutlinedButton(
                                              onPressed:
                                                  () => Navigator.of(
                                                    context,
                                                  ).pop(false),
                                              style: OutlinedButton.styleFrom(
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(24),
                                                ),
                                                backgroundColor:
                                                    Colors.grey[300],
                                                side: BorderSide.none,
                                                textStyle: const TextStyle(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 14,
                                                ),
                                              ),
                                              child: const Text(
                                                "Back",
                                                style: TextStyle(
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 16),
                                          SizedBox(
                                            width: 100,
                                            height: 40,
                                            child: ElevatedButton(
                                              onPressed: () async {
                                                // tutup dialog konfirmasi dulu
                                                Navigator.of(context).pop(true);
                                                // lalu kirim ke BE
                                                await _createProcedureLog();
                                              },
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor: Colors.blue,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(24),
                                                ),
                                                elevation: 0,
                                                textStyle: const TextStyle(
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 14,
                                                ),
                                              ),
                                              child: const Text("Send"),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                          );

                          if (confirmed == true) {
                            await _createProcedureLog();
                            await showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder:
                                  (context) => Dialog(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 32,
                                        horizontal: 24,
                                      ),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          CircleAvatar(
                                            radius: 32,
                                            backgroundColor: Colors.green,
                                            child: Icon(
                                              Icons.check,
                                              color: Colors.white,
                                              size: 40,
                                            ),
                                          ),
                                          const SizedBox(height: 24),
                                          const Text(
                                            "Epa Successfully Submited",
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 18,
                                            ),
                                          ),
                                          const SizedBox(height: 24),
                                          SizedBox(
                                            width: double.infinity,
                                            child: ElevatedButton(
                                              onPressed: () {
                                                Navigator.of(context).pop();
                                                nav.toEpaProcedureLog();
                                              },
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor: Colors.blue,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(24),
                                                ),
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      vertical: 12,
                                                    ),
                                              ),
                                              child: const Text(
                                                "Close",
                                                style: TextStyle(fontSize: 16),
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
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(32),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 14),
                        textStyle: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      child: Text("Continue"),
                    ),
                  ),
                ),
                SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
