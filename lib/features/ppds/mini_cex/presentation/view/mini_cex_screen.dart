import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/database/model/mini_cex/division_exam_request_model.dart';
import 'package:urolog/gen/colors.gen.dart';
import 'package:urolog/shared/common_widgets/custom_form_field.dart';
import 'package:urolog/shared/common_widgets/custom_picker_api.dart';
import 'package:urolog/shared/common_widgets/gender_picker.dart';
import 'package:urolog/shared/common_widgets/rating_selector.dart';
import 'package:urolog/shared/widgets/custom_app_bar.dart';
import 'package:urolog/shared/widgets/custom_title_form_text.dart';
import '../../../../../app/constants/app_constants.dart';
import '../../../../../database/model/mini_cex/create_exam_request_model.dart';
import '../../../../../database/model/mini_cex/rating_mini_cex_request_model.dart';
import '../../../../../utils/di.dart';
import '../../../../auth/model/login_response_model.dart';
import '../../../epa_assessment/model/level_of_complexity_response_model.dart';
import '../../../epa_assessment/presentation/view_model/epa_assesment_view_model.dart';
import '../../../notifikasi/presentation/view_model/notifcation_view_model.dart';
import '../../model/exam_index_response_model.dart';
import '../../model/rating_mini_cex_response_model.dart';
import '../view_model/mini_cex_list_view_model.dart';

class MiniCexScreen extends StatefulWidget {
  const MiniCexScreen({super.key});

  @override
  State<MiniCexScreen> createState() => _MiniCexScreenState();
}

class _MiniCexScreenState extends State<MiniCexScreen> {
  final TextEditingController timeController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController divisionSearchController =
      TextEditingController();
  final TextEditingController _supervisorSearchController =
      TextEditingController();
  final TextEditingController _focusExamSearchController =
      TextEditingController();
  final TextEditingController _locationSearchController =
      TextEditingController();
  final TextEditingController _patientTypeSearchController =
      TextEditingController();
  final TextEditingController _divisionExamSearchController =
      TextEditingController();
  final TextEditingController ageController = TextEditingController();

  final int _satisfaction = 0;
  final _formKey = GlobalKey<FormState>();
  final TextEditingController patientNameController = TextEditingController();
  final TextEditingController genderSearchController = TextEditingController();
  List<Map<String, String>> supervisorOptions = [];
  List<Map<String, String>> focusExamOptions = [];
  List<Map<String, String>> locationOptions = [];
  List<Map<String, String>> patientTypeOptions = [];
  List<Map<String, String>> divisionExamOptions = [];
  List<DataLevelOfComplexity> _complexityItems = [];

  List<RatingMiniCexResponseData> _ratingItems = [];
  int? _satisfactionRateId;
  int _satisfactionDisplay = 0;
  MahasiswaUser? mahasiswauser;
  DataLevelOfComplexity? _selectedComplexityItem;
  ExamIndexResponseModel? examResponse;
  DateTime? _selectedDate;
  String? _selectedGenderCode;
  final int _selectedComplexity = 0;
  final int _examTotal = 0;
  bool? check2 = false;
  bool _isSubmitting = false;
  int? _selectedKonsulenId;
  int? _selectedFocusExamId;
  int? _selectedDivisionExamId;
  int? _selectedPatientTypeId;
  int? _selectedLocationId;

  // Date and time pick
  // Future<void> _pickDate() async {
  //   DateTime? picked = await showDatePicker(
  //     context: context,
  //     initialDate: DateTime.now(),
  //     firstDate: DateTime(2022),
  //     lastDate: DateTime(2100),
  //   );
  //   if (picked != null) {
  //     dateController.text = DateFormat('yyyy-MM-dd').format(picked);
  //   }
  // }

  Future<void> _pickTime() async {
    TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      timeController.text = picked.format(context);
    }
  }

  final List<CustomPickerApi> _itemsLocation = [];
  final bool _loadingLocation = true;
  String? _errorLocation;
  CustomPickerApi? _selectedLocation;

  final List<CustomPickerApi> _itemsFocus = [];
  final bool _loadingFocus = true;
  String? _errorFocus;
  CustomPickerApi? _selectedFocus;

  final List<CustomPickerApi> _itemsGender = [];
  final bool _loadingGender = true;
  String? _errorGender;
  CustomPickerApi? _selectedGender;
  int _getNextExamNumber() {
    if (examResponse == null || examResponse!.data.isEmpty) {
      return 1; // default kalau belum ada
    }

    // ambil semua examName, parse angkanya
    final nums =
        examResponse!.data.map((e) {
          final match = RegExp(r'(\d+)$').firstMatch(e.namaUjian ?? '');
          return match != null ? int.parse(match.group(1)!) : 0;
        }).toList();

    final maxNum = nums.isEmpty ? 0 : nums.reduce((a, b) => a > b ? a : b);
    return maxNum + 1; // next unique
  }

  Future<void> _submitMiniCex() async {
    // 1) Validasi
    if (_selectedDivisionExamId == null ||
        _selectedKonsulenId == null ||
        _selectedPatientTypeId == null ||
        _selectedLocationId == null ||
        _selectedComplexityItem == null ||
        _selectedFocusExamId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please complete all selections')),
      );
      return;
    }

    // 2) Parse tanggal
    DateTime parsedDate;
    try {
      final txt = dateController.text.trim();
      if (txt.isEmpty && _selectedDate == null) {
        throw const FormatException('Date is empty');
      }
      if (_selectedDate != null) {
        parsedDate = _selectedDate!;
      } else if (txt.contains('-') && txt.split('-').first.length <= 2) {
        parsedDate = DateFormat('dd-MM-yyyy').parse(txt);
      } else {
        parsedDate = DateFormat('yyyy-MM-dd').parse(txt);
      }
    } catch (_) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Invalid date format')));
      return;
    }

    // 3) Parse waktu
    int hour = 0, minute = 0;
    try {
      final t = timeController.text.trim();
      if (RegExp(r'^\d{1,2}:\d{2}$').hasMatch(t)) {
        final p = DateFormat('HH:mm').parse(t);
        hour = p.hour;
        minute = p.minute;
      } else {
        final p = DateFormat('h:mm a').parse(t); // 9:00 AM
        hour = p.hour;
        minute = p.minute;
      }
    } catch (_) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Invalid time format')));
      return;
    }

    final estimatedDt = DateTime(
      parsedDate.year,
      parsedDate.month,
      parsedDate.day,
      hour,
      minute,
    );

    final estimatedStr = DateFormat('yyyy-MM-dd HH:mm:ss').format(estimatedDt);
    final nextExamNumber = _getNextExamNumber();
    // 4) Build payload
    final req = CreateExamRequestModel(
      examName: 'Exam number $nextExamNumber',
      estimatedDateTime: estimatedStr,
      division: _selectedDivisionExamId!,
      supervisorId: _selectedKonsulenId!,
      patientName: patientNameController.text.trim(),
      patientAge: int.parse(ageController.text.trim()),
      patientGender: _selectedGenderCode!, // 'L' / 'P'
      patientType: _selectedPatientTypeId!,
      location: _selectedLocationId!,
      complexityLevel: _selectedComplexityItem!.id,
      focus: _selectedFocusExamId!,
      satisfaction: _satisfactionRateId!,
      description: null,
    );

    // 5) Loading
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    try {
      // 🔗 Panggil lewat ViewModel (Provider)
      final vm = context.read<MiniCexListViewModel>();
      final res = await vm.submitMiniCex(req);

      if (!mounted) return;
      Navigator.of(context).pop(); // tutup loading

      // 6) Handle hasil
      if (res != null && (res.status == 200 || res.status == 201)) {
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
                      nav.toHome();
                      nav.toMiniCexList();
                    },
                    child: const Text('OK'),
                  ),
                ],
              ),
        );
      } else {
        final msg =
            vm.error ?? res?.statusMessage ?? 'Failed to submit Mini-CEX';
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(msg)));
      }
    } catch (e) {
      if (!mounted) return;
      Navigator.of(context).pop(); // tutup loading
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to submit Mini-CEX: $e')));
    }
  }

  // void _safeSnack(String msg) {
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     if (!mounted) return;
  //     final messenger = ScaffoldMessenger.maybeOf(context);
  //     messenger?.showSnackBar(SnackBar(content: Text(msg)));
  //   });
  // }

  Future<void> _loadExamIndex() async {
    final vm = context.read<MiniCexListViewModel>();
    await vm.loadExamIndexForLoggedUser(page: 1, perPage: 999);

    if (!mounted) return;

    setState(() {
      examResponse = vm.examIndex;
    });
  }

  Future<void> _loadRatingMiniCex() async {
    final vm = context.read<MiniCexListViewModel>();

    // Kalau rating belum di-load, kamu bisa trigger di sini (opsional):
    if (vm.rating == null) {
      await vm.initMiniCexMasters(
        ratingReq: RatingMiniCexRequestModel(
          keyName: "type|groub",
          keyOperator: "=|=",
          keyValue: "Satisfaction with MiniCEX|minicek",
          orderBy: "order",
          orderType: "asc",
          additionalRelations: const ["itemPenilaian"],
          filterData: true,
          showRelatedData: true,
        ),
        loadPatientTypes: false,
        loadFocusExam: false,
        loadLocation: false,
        loadComplexity: false,
      );
    }

    if (!mounted) return;

    final resp = vm.rating;
    if (resp == null || resp.data.isEmpty) {
      setState(() {
        _ratingItems = [];
        _satisfactionDisplay = 0;
        _satisfactionRateId = null;
      });
      return;
    }

    int asInt(String s) => int.tryParse(s) ?? 0;
    final items = List<RatingMiniCexResponseData>.from(resp.data)
      ..sort((a, b) => asInt(a.order).compareTo(asInt(b.order)));

    setState(() {
      _ratingItems = items;
      _satisfactionDisplay = 0;
      _satisfactionRateId = null;
    });
  }

  Future<void> _loadKonsulen() async {
    final vm = context.read<MiniCexListViewModel>();

    // Kalau konsulen belum ada, trigger load (RS id contoh "2")
    if (vm.konsulens == null) {
      await vm.initMiniCexMasters(
        konsulenRumahSakitId: "2",
        loadPatientTypes: false,
        loadFocusExam: false,
        loadLocation: false,
        loadComplexity: false,
      );
    }

    if (!mounted) return;

    final konsulenResp = vm.konsulens;
    if (konsulenResp == null || konsulenResp.data.isEmpty) {
      setState(() {
        supervisorOptions = [];
        _selectedKonsulenId = null;
        _supervisorSearchController.clear();
      });
      return;
    }

    setState(() {
      supervisorOptions =
          konsulenResp.data
              .map((k) => {"value": k.id.toString(), "label": k.nama})
              .toList();

      if (supervisorOptions.isNotEmpty) {
        _supervisorSearchController.text = supervisorOptions.first['label']!;
        _selectedKonsulenId = int.tryParse(supervisorOptions.first['value']!);
      }
    });
  }

  Future<void> _loadFocusExam() async {
    final vm = context.read<MiniCexListViewModel>();

    if (vm.focusExam == null) {
      await vm.initMiniCexMasters(
        loadFocusExam: true,
        loadPatientTypes: false,
        loadLocation: false,
        loadComplexity: false,
      );
    }

    if (!mounted) return;

    final resp = vm.focusExam;
    if (resp == null || resp.data.isEmpty) {
      setState(() {
        focusExamOptions = [];
        _selectedFocusExamId = null;
        _focusExamSearchController.clear();
      });
      return;
    }

    setState(() {
      focusExamOptions =
          resp.data
              .map((k) => {"value": k.id.toString(), "label": k.name})
              .toList();

      if (focusExamOptions.isNotEmpty) {
        _focusExamSearchController.text = focusExamOptions.first['label']!;
        _selectedFocusExamId = int.tryParse(focusExamOptions.first['value']!);
      }
    });
  }

  Future<void> _loadLocation() async {
    final vm = context.read<MiniCexListViewModel>();

    if (vm.locations == null) {
      await vm.initMiniCexMasters(
        loadLocation: true,
        loadPatientTypes: false,
        loadFocusExam: false,
        loadComplexity: false,
      );
    }

    if (!mounted) return;

    final resp = vm.locations;
    if (resp == null || resp.data.isEmpty) {
      setState(() {
        locationOptions = [];
        _selectedLocationId = null;
        _locationSearchController.clear();
      });
      return;
    }

    setState(() {
      locationOptions =
          resp.data
              .map((k) => {"value": k.id.toString(), "label": k.name})
              .toList();

      if (locationOptions.isNotEmpty) {
        _locationSearchController.text = locationOptions.first['label']!;
        _selectedLocationId = int.tryParse(locationOptions.first['value']!);
      }
    });
  }

  Future<void> _loadPatientType() async {
    final vm = context.read<MiniCexListViewModel>();

    if (vm.patientTypes == null) {
      await vm.initMiniCexMasters(
        loadPatientTypes: true,
        loadFocusExam: false,
        loadLocation: false,
        loadComplexity: false,
      );
    }

    if (!mounted) return;

    final resp = vm.patientTypes;
    if (resp == null || resp.data.isEmpty) {
      setState(() {
        patientTypeOptions = [];
        _selectedPatientTypeId = null;
        _patientTypeSearchController.clear();
      });
      return;
    }

    setState(() {
      patientTypeOptions =
          resp.data
              .map((k) => {"value": k.id.toString(), "label": k.name})
              .toList();

      if (patientTypeOptions.isNotEmpty) {
        _patientTypeSearchController.text = patientTypeOptions.first['label']!;
        _selectedPatientTypeId = int.tryParse(
          patientTypeOptions.first['value']!,
        );
      }
    });
  }

  Future<void> _loadDivisionExam() async {
    final vm = context.read<MiniCexListViewModel>();

    if (vm.divisionExam == null) {
      await vm.initMiniCexMasters(
        divisionReq: DivisionExamRequestModel(
          filterData: true,
          keyName: "rumah_sakit_id",
          keyOperator: "=",
          keyValue: "1",
        ),
        loadPatientTypes: false,
        loadFocusExam: false,
        loadLocation: false,
        loadComplexity: false,
      );
    }

    if (!mounted) return;

    final resp = vm.divisionExam;
    if (resp == null || resp.data.isEmpty) {
      setState(() {
        divisionExamOptions = [];
        _selectedDivisionExamId = null;
        _divisionExamSearchController.clear();
      });
      return;
    }

    setState(() {
      divisionExamOptions =
          resp.data
              .map((k) => {"value": k.id.toString(), "label": k.name})
              .toList();

      if (divisionExamOptions.isNotEmpty) {
        _divisionExamSearchController.text =
            divisionExamOptions.first['label']!;
        _selectedDivisionExamId = int.tryParse(
          divisionExamOptions.first['value']!,
        );
      }
    });
  }

  Future<void> _loadComplexityAndEntrustment() async {
    final vm = context.read<MiniCexListViewModel>();

    if (vm.complexityDifficulty == null) {
      await vm.initMiniCexMasters(
        loadPatientTypes: false,
        loadFocusExam: false,
        loadLocation: false,
        loadComplexity: true, // ✅ difficulty
      );
    }

    if (!mounted) return;

    final resp = vm.complexityDifficulty;
    if (resp == null || resp.data.isEmpty) {
      setState(() {
        _complexityItems = [];
        _selectedComplexityItem = null;
      });
      return;
    }

    int asNum(String s) => int.tryParse(s) ?? 0;
    final items = [...resp.data]
      ..sort((a, b) => asNum(a.order).compareTo(asNum(b.order)));

    setState(() {
      _complexityItems = items;
      _selectedComplexityItem =
          _complexityItems.isNotEmpty ? _complexityItems.first : null;
    });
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
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadExamIndex();
      _loadKonsulen();
      _loadComplexityAndEntrustment();
      _loadFocusExam();
      _loadDivisionExam();
      _loadPatientType();
      _loadLocation();
      _loadRatingMiniCex();
    });
  }

  @override
  void dispose() {
    dateController.dispose();
    timeController.dispose();
    patientNameController.dispose();
    divisionSearchController.dispose();
    ageController.dispose();
    _supervisorSearchController.dispose();
    _focusExamSearchController.dispose();
    _divisionExamSearchController.dispose();
    _patientTypeSearchController.dispose();
    _locationSearchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    int? _getSelectedKonsulenUserId() {
      final vm = context.read<EpaAssesmentViewModel>();
      final list = vm.konsulens?.data ?? const [];

      try {
        final kons = list.firstWhere((k) => k.id == _selectedKonsulenId);
        final userIdStr = kons.userId.toString();
        return int.tryParse(userIdStr);
      } catch (_) {
        return null;
      }
    }

    final isLoadingExam = examResponse == null;
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Mini Clinical Evaluation Exercise',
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
                Card(
                  margin: const EdgeInsets.only(left: 0, right: 0),
                  elevation: 0,
                  color: const Color(0xFFDDEEFF),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.all(10),
                      child: Text(
                        'Exam number ${examResponse?.dataCount}',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ),
                CustomTitleFormText(text: "Date"),
                CustomFormField(
                  isRead: true,
                  hintText: 'Select Date',
                  borderCOlor: AppColors.textInputBorder,
                  fillColor: AppColors.textInputFill,
                  borderRadius: 10.sp,
                  controller: dateController,
                  suffixIcon: GestureDetector(
                    onTap: () async {
                      DateTime? picked = await showDatePicker(
                        context: context,
                        initialDate: _selectedDate ?? DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2100),
                      );
                      if (picked != null) {
                        setState(() {
                          _selectedDate = picked;
                          dateController.text =
                              '${picked.day}-${picked.month}-${picked.year}';
                        });
                      }
                    },
                    child: Icon(
                      Icons.calendar_today,
                      size: 21.sp,
                      color: AppColors.c0C89BF,
                    ),
                  ),
                ),
                CustomTitleFormText(text: "Time"),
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
                CustomTitleFormText(text: "Division"),
                GestureDetector(
                  onTap:
                      () => _showSearchDialog(
                        title: "Select Division",
                        options: divisionExamOptions,
                        controller: _divisionExamSearchController,
                        onSelect:
                            (selected) => setState(
                              () =>
                                  _divisionExamSearchController.text =
                                      selected['label']!,
                            ),
                      ),
                  child: AbsorbPointer(
                    child: CustomFormField(
                      controller: _divisionExamSearchController,
                      borderCOlor: AppColors.textInputBorder,
                      fillColor: AppColors.textInputFill,
                      hintText: 'Search Division',
                      validator:
                          (s) =>
                              (s == null || s.trim().isEmpty)
                                  ? 'Required'
                                  : null,
                      prefixIcon: Icon(Icons.search),
                    ),
                  ),
                ),
                CustomTitleFormText(text: "Supervisor Name"),
                GestureDetector(
                  onTap:
                      () => _showSearchDialog(
                        title: "Select Supervisor",
                        options: supervisorOptions,
                        controller: _supervisorSearchController,
                        onSelect:
                            (selected) => setState(
                              () =>
                                  _supervisorSearchController.text =
                                      selected['label']!,
                            ),
                      ),
                  child: AbsorbPointer(
                    child: CustomFormField(
                      controller: _supervisorSearchController,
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
                CustomTitleFormText(text: "Patient Name"),
                CustomFormField(
                  controller: patientNameController,
                  borderCOlor: AppColors.textInputBorder,
                  fillColor: AppColors.textInputFill,
                  hintText: "Enter patient name",
                  suffixIcon: Icon(Icons.people),
                  validator:
                      (v) => (v == null || v.isEmpty) ? "Required" : null,
                ),
                CustomTitleFormText(text: "Age"),
                CustomFormField(
                  controller: ageController,
                  borderCOlor: AppColors.textInputBorder,
                  fillColor: AppColors.textInputFill,
                  hintText: "Enter Age",
                  validator:
                      (v) => (v == null || v.isEmpty) ? "Required" : null,
                  inputType: TextInputType.number,
                ),
                CustomTitleFormText(text: "Gender"),
                GenderPicker(
                  title: "Select Gender",
                  inputDecoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: AppColors.textInputBorder),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: AppColors.textInputBorder),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: AppColors.textInputBorder),
                    ),
                    fillColor: AppColors.textInputFill,
                    filled: true,
                    contentPadding: EdgeInsets.all(10.sp),
                  ),
                  validator:
                      (s) =>
                          (s == null || s.trim().isEmpty) ? 'Required' : null,
                  selectedGenderText: genderSearchController.text,
                  onSelect: (code) {
                    setState(() {
                      _selectedGenderCode = code; // 'L' / 'P'
                    });
                  },
                ),
                CustomTitleFormText(text: "Patient Type"),
                GestureDetector(
                  onTap:
                      () => _showSearchDialog(
                        title: "Select Patient Type",
                        options: patientTypeOptions,
                        controller: _patientTypeSearchController,
                        onSelect:
                            (selected) => setState(
                              () =>
                                  _patientTypeSearchController.text =
                                      selected['label']!,
                            ),
                      ),
                  child: AbsorbPointer(
                    child: CustomFormField(
                      controller: _patientTypeSearchController,
                      borderCOlor: AppColors.textInputBorder,
                      fillColor: AppColors.textInputFill,
                      hintText: 'Search Patient Type',
                      validator:
                          (s) =>
                              (s == null || s.trim().isEmpty)
                                  ? 'Required'
                                  : null,
                      prefixIcon: Icon(Icons.search),
                    ),
                  ),
                ),
                CustomTitleFormText(text: "Location"),
                GestureDetector(
                  onTap:
                      () => _showSearchDialog(
                        title: "Select Location Departement",
                        options: locationOptions,
                        controller: _locationSearchController,
                        onSelect:
                            (selected) => setState(
                              () =>
                                  _locationSearchController.text =
                                      selected['label']!,
                            ),
                      ),
                  child: AbsorbPointer(
                    child: CustomFormField(
                      controller: _locationSearchController,
                      borderCOlor: AppColors.textInputBorder,
                      fillColor: AppColors.textInputFill,
                      hintText: 'Search Location Departement',
                      validator:
                          (s) =>
                              (s == null || s.trim().isEmpty)
                                  ? 'Required'
                                  : null,
                      prefixIcon: Icon(Icons.search),
                    ),
                  ),
                ),
                CustomTitleFormText(text: "Level of complexity"),
                SizedBox(
                  height: 70,
                  child:
                      _complexityItems.isEmpty
                          ? const Center(child: Text("Loading..."))
                          : ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: _complexityItems.length,
                            separatorBuilder:
                                (_, _) => const SizedBox(width: 10),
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
                CustomTitleFormText(text: "Focus"),
                GestureDetector(
                  onTap:
                      () => _showSearchDialog(
                        title: "Select Item",
                        options: focusExamOptions,
                        controller: _focusExamSearchController,
                        onSelect:
                            (selected) => setState(
                              () =>
                                  _focusExamSearchController.text =
                                      selected['label']!,
                            ),
                      ),
                  child: AbsorbPointer(
                    child: CustomFormField(
                      controller: _focusExamSearchController,
                      borderCOlor: AppColors.textInputBorder,
                      fillColor: AppColors.textInputFill,
                      hintText: 'Search Focus Exam',
                      validator:
                          (s) =>
                              (s == null || s.trim().isEmpty)
                                  ? 'Required'
                                  : null,
                      prefixIcon: Icon(Icons.search),
                    ),
                  ),
                ),
                CustomTitleFormText(text: "Student Satisfaction with MiniCEX"),
                RatingSelector(
                  min: 1,
                  max: _ratingItems.isEmpty ? 10 : _ratingItems.length,
                  initialValue: _satisfactionDisplay,
                  enabled: _ratingItems.isNotEmpty,
                  onChanged: (value) {
                    if (_ratingItems.isNotEmpty) {
                      final idx = (value - 1).clamp(0, _ratingItems.length - 1);
                      final selected = _ratingItems[idx];
                      setState(() {
                        _satisfactionDisplay = value; // 1..N untuk UI
                        _satisfactionRateId =
                            selected.id; // ID rating untuk submit
                      });
                    } else {
                      setState(() {
                        _satisfactionDisplay = value;
                        _satisfactionRateId = null;
                      });
                    }
                  },
                ),
                Container(
                  margin: EdgeInsets.all(0), // Outer margin
                  alignment:
                      Alignment.centerLeft, // Align entire tile to the left
                  child: CheckboxListTile(
                    value: check2,
                    onChanged: (bool? value) {
                      setState(() {
                        check2 = value;
                      });
                    },
                    title: Text(
                      "I acknowledge the completion of this evaluation",
                      textAlign: TextAlign.left,
                      style: TextStyle(fontSize: 12),
                    ),
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.only(left: 0),
                    activeColor: Color(0xFF084287), // ✅ Selected checkbox color
                  ),
                ),
                Center(
                  // Centers the button in the screen
                  child: ElevatedButton(
                    onPressed: () async {
                      final confirmed = await showDialog<bool>(
                        context: context,
                        barrierDismissible: false,
                        builder:
                            (context) => WillPopScope(
                              onWillPop: () async => false,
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
                                title: const Text(
                                  "Confirm Submission",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 19,
                                    height: 1.3,
                                  ),
                                ),
                                content: const Text(
                                  "Check again to ensure everything is correct.",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(fontSize: 15, height: 1.5),
                                ),
                                actions: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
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
                                            backgroundColor: Colors.grey[300],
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
                                          onPressed:
                                              _isSubmitting
                                                  ? null
                                                  : () async {
                                                    if (!mounted) return;
                                                    setState(
                                                      () =>
                                                          _isSubmitting = true,
                                                    );
                                                    final notifVm =
                                                        context
                                                            .read<
                                                              NotificationPushMessageViewModel
                                                            >();
                                                    final receiverId =
                                                        _getSelectedKonsulenUserId();
                                                    final studentName =
                                                        (appData.read(kKeyName)
                                                            as String?) ??
                                                        'Mahasiswa';
                                                    await notifVm.send(
                                                      title:
                                                          'Create Mini-Cex mahasiswa',
                                                      body:
                                                          '$studentName,Telah membuat research kepada anda👋',
                                                      userId: receiverId ?? 0,
                                                    );

                                                    Navigator.of(context).pop();

                                                    // jalankan submit
                                                    await _submitMiniCex();

                                                    if (!mounted) return;
                                                    setState(
                                                      () =>
                                                          _isSubmitting = false,
                                                    );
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
                                        "Mini CEX Submited",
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
                                            nav.toHome();
                                            nav.toMiniCexList();
                                          },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.blue,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(24),
                                            ),
                                            padding: const EdgeInsets.symmetric(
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
                    },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 16,
                      ),
                      backgroundColor: Color(0xFF084287),
                      elevation: 0, // Button background color
                    ),
                    child: Text('Next', style: TextStyle(fontSize: 18)),
                  ),
                ),
                SizedBox(height: 24),
              ],
              // Your content here
            ),
          ),
        ),
      ),
    );
  }
}
