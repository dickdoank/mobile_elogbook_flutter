import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'package:urolog/gen/colors.gen.dart';
import 'package:urolog/shared/common_widgets/custom_form_field.dart';
import 'package:urolog/shared/common_widgets/custom_picker_api.dart';
import 'package:urolog/shared/common_widgets/division_picker.dart';
import 'package:urolog/shared/common_widgets/gender_picker.dart';
import 'package:urolog/shared/common_widgets/rating_selector.dart';
import 'package:urolog/shared/widgets/custom_app_bar.dart';
import 'package:urolog/shared/widgets/custom_title_form_text.dart';
import '../../model/mini_cex_detail_log_response_model.dart';
import '../view_model/mini_cex_list_view_model.dart'; // pastikan import model detailnya

class FilledMiniCexScreen extends StatefulWidget {
  final String slug; // dipakai untuk load detail
  final String statusId; // optional (fallback banner)

  const FilledMiniCexScreen({
    super.key,
    required this.slug,
    required this.statusId,
  });

  @override
  State<FilledMiniCexScreen> createState() => _FilledMiniCexScreenState();
}

class _FilledMiniCexScreenState extends State<FilledMiniCexScreen> {
  final TextEditingController timeController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController divisionSearchController =
      TextEditingController();
  final TextEditingController supervisorController = TextEditingController();
  final TextEditingController patientNameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();

  // UI pickers (readOnly)
  List<CustomPickerApi> _itemsLocation = [];
  CustomPickerApi? _selectedLocation;

  List<CustomPickerApi> _itemsFocus = [];
  CustomPickerApi? _selectedFocus;

  final List<CustomPickerApi> _itemsPatientType = [];
  CustomPickerApi? _selectedPatientType;

  // gender picker
  String? _selectedGenderCode; // 'L' / 'P'
  String _selectedGenderText = ''; // Male/Female

  // complexity radio (Simple/Moderate/Complex)
  int _selectedComplexity = -1;

  @override
  void initState() {
    super.initState();
    _primeStaticPickers();

    // load detail setelah frame pertama
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MiniCexListViewModel>().loadMiniCexLogDetailBySlug(
        widget.slug,
      );
    });
  }

  void _primeStaticPickers() {
    _itemsLocation = const [];
    _selectedLocation = null;

    _itemsFocus = const [];
    _selectedFocus = null;
  }

  @override
  void dispose() {
    dateController.dispose();
    timeController.dispose();
    patientNameController.dispose();
    divisionSearchController.dispose();
    supervisorController.dispose();
    ageController.dispose();
    super.dispose();
  }

  // ===== Helpers mapping =====
  String _fmtDate(DateTime? dt) {
    if (dt == null) return '';
    return '${dt.year.toString().padLeft(4, '0')}-'
        '${dt.month.toString().padLeft(2, '0')}-'
        '${dt.day.toString().padLeft(2, '0')}';
  }

  String _fmtTime(DateTime? dt) {
    if (dt == null) return '';
    return '${dt.hour.toString().padLeft(2, '0')}:'
        '${dt.minute.toString().padLeft(2, '0')}';
  }

  DateTime? _pickBestDateTime(MiniCexLogResponseData? d) {
    return d?.estimateTanggalWaktuDilakukan ??
        d?.tanggalWaktuDisetujui ??
        d?.tanggalWaktuDiajukan;
  }

  String _genderText(String? code) {
    switch ((code ?? '').toUpperCase()) {
      case 'L':
        return 'Male';
      case 'P':
        return 'Female';
      default:
        return '';
    }
  }

  (Color bg, String label) _statusStyle(MiniCexLogResponseData? d) {
    final apiLabel = d?.status?.name?.trim();
    if ((apiLabel ?? '').isNotEmpty) {
      final lower = apiLabel!.toLowerCase();
      if (lower.contains('approved') || lower.contains('complete')) {
        return (Colors.green.shade50, 'Approved');
      }
      if (lower.contains('reject')) {
        return (Colors.grey.shade50, 'Rejected');
      }
      return (Colors.deepOrange.shade50, 'To Be Assessed');
    }

    final id = int.tryParse(widget.statusId) ?? 0;
    if (id == 1) return (Colors.green.shade50, 'Approved');
    if (id == 2) return (Colors.grey.shade50, 'Rejected');
    return (Colors.deepOrange.shade50, 'To Be Assessed');
  }

  void _fillControllersFromResponse(MiniCexLogResponseData d) {
    final best = _pickBestDateTime(d);
    dateController.text = _fmtDate(best);
    timeController.text = _fmtTime(best);

    divisionSearchController.text = d.divisi?.name ?? '';

    supervisorController.text =
        (d.konsulen?.nama ?? '').isNotEmpty ? 'dr. ${d.konsulen!.nama}' : '';

    patientNameController.text = d.pasien?.namaPasien ?? '';
    ageController.text = d.pasien?.usia ?? '';

    _selectedGenderCode = d.pasien?.jenisKelamin;
    _selectedGenderText = _genderText(_selectedGenderCode);

    final patientTypeName = d.pasien?.type?.name ?? '';
    _selectedPatientType =
        (patientTypeName.isNotEmpty)
            ? CustomPickerApi(id: 0, nama: patientTypeName)
            : null;

    final focusName = d.focus?.name ?? '';
    _selectedFocus =
        (focusName.isNotEmpty) ? CustomPickerApi(id: 0, nama: focusName) : null;

    final diffName =
        d.levelOfComplexity.isNotEmpty
            ? (d.levelOfComplexity.first.rate?.name ?? '')
            : '';
    _selectedComplexity = switch (diffName.toLowerCase()) {
      'simple' => 0,
      'moderate' => 1,
      'complex' => 2,
      _ => -1,
    };
  }

  int _satisfactionValue(MiniCexLogResponseData? d) {
    if (d == null || d.satisfying.isEmpty) return 0;
    final orderStr = d.satisfying.first.rate?.order ?? '';
    final byOrder = int.tryParse(orderStr);
    if (byOrder != null) return byOrder;
    final nameStr = d.satisfying.first.rate?.name ?? '';
    final byName = int.tryParse(nameStr);
    if (byName != null) return byName;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<MiniCexListViewModel>(
      builder: (_, vm, _) {
        final detail = vm.miniCexDetailResp?.data;

        if (detail != null && dateController.text.isEmpty && mounted) {
          _fillControllersFromResponse(detail);
        }

        final (bgColor, statusLabel) = _statusStyle(detail);
        final ratingInitial = _satisfactionValue(detail);

        return Scaffold(
          appBar: CustomAppBar(
            title: 'Mini Clinical Evaluation Exercise',
            onBackPressed: () => Navigator.of(context).pop(),
          ),
          backgroundColor: Colors.white,
          body: SafeArea(
            child:
                vm.loadingMiniCexDetail
                    ? const Center(child: CircularProgressIndicator())
                    : (detail == null
                        ? Center(
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Text(
                              vm.miniCexDetailError ??
                                  'No items available available for this log.',
                            ),
                          ),
                        )
                        : SingleChildScrollView(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 0.h,
                          ),
                          child: IgnorePointer(
                            // ⛔️ bikin semua child non-interactive (scroll tetap bisa)
                            ignoring: true,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Status Banner
                                Card(
                                  margin: const EdgeInsets.only(
                                    left: 0,
                                    right: 0,
                                  ),
                                  elevation: 0,
                                  color: bgColor,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Center(
                                    child: Padding(
                                      padding: const EdgeInsets.all(10),
                                      child: Text(
                                        statusLabel,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),

                                // Date
                                CustomTitleFormText(text: "Date"),
                                CustomFormField(
                                  isRead: true,
                                  hintText: 'Select Date',
                                  borderCOlor: AppColors.textInputBorder,
                                  fillColor: AppColors.textInputFill,
                                  borderRadius: 10.sp,
                                  controller: dateController,
                                  suffixIcon: Icon(
                                    Icons.calendar_today,
                                    size: 21.sp,
                                    color: AppColors.c0C89BF,
                                  ),
                                ),

                                // Time
                                CustomTitleFormText(text: "Time"),
                                CustomFormField(
                                  controller: timeController,
                                  borderCOlor: AppColors.textInputBorder,
                                  fillColor: AppColors.textInputFill,
                                  isRead: true,
                                  hintText: "Select time",
                                  suffixIcon: const Icon(Icons.access_time),
                                ),

                                // Division
                                CustomTitleFormText(text: "Division"),
                                DivisionPicker(
                                  enabled: false,
                                  title: "Select Division",
                                  validator: (_) => null,
                                  selectedDivisionText:
                                      divisionSearchController.text,
                                  onSelect: (_) {},
                                ),

                                // Supervisor
                                CustomTitleFormText(text: "Supervisor Name"),
                                CustomFormField(
                                  controller: supervisorController,
                                  borderCOlor: AppColors.textInputBorder,
                                  fillColor: AppColors.textInputFill,
                                  hintText: 'Search supervisor',
                                  isRead: true,
                                  prefixIcon: const Icon(Icons.search),
                                ),

                                // Patient Name
                                CustomTitleFormText(text: "Patient Name"),
                                CustomFormField(
                                  controller: patientNameController,
                                  borderCOlor: AppColors.textInputBorder,
                                  fillColor: AppColors.textInputFill,
                                  hintText: "Enter patient name",
                                  isRead: true,
                                  suffixIcon: const Icon(Icons.people),
                                ),

                                // Age
                                CustomTitleFormText(text: "Age"),
                                CustomFormField(
                                  controller: ageController,
                                  borderCOlor: AppColors.textInputBorder,
                                  fillColor: AppColors.textInputFill,
                                  hintText: "Enter Age",
                                  isRead: true,
                                  inputType: TextInputType.number,
                                ),

                                // Gender
                                CustomTitleFormText(text: "Gender"),
                                GenderPicker(
                                  enabled: false,
                                  title: "Select Gender",
                                  inputDecoration: InputDecoration(
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide(
                                        color: AppColors.textInputBorder,
                                      ),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide(
                                        color: AppColors.textInputBorder,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide(
                                        color: AppColors.textInputBorder,
                                      ),
                                    ),
                                    fillColor: AppColors.textInputFill,
                                    filled: true,
                                    contentPadding: EdgeInsets.all(10.sp),
                                  ),
                                  validator: (_) => null,
                                  selectedGenderText: _selectedGenderText,
                                  onSelect: (_) {},
                                ),

                                // Patient Type
                                CustomTitleFormText(text: "Patient Type"),
                                CustomPickerWidget(
                                  enabled: false,
                                  items: _itemsPatientType,
                                  isLoading: false,
                                  error: null,
                                  selectedText:
                                      _selectedPatientType?.nama ?? '',
                                  onSelect: (_) {},
                                  onRetry: () {},
                                ),

                                // Location (tidak ada di response detail)
                                CustomTitleFormText(text: "Location"),
                                CustomPickerWidget(
                                  enabled: false,
                                  items: _itemsLocation,
                                  isLoading: false,
                                  error: null,
                                  selectedText: _selectedLocation?.nama ?? '',
                                  onSelect: (_) {},
                                  onRetry: () {},
                                ),

                                // Level of complexity
                                CustomTitleFormText(
                                  text: "Level of complexity",
                                ),
                                SizedBox(
                                  height: 50,
                                  child: ListView.separated(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: 3,
                                    separatorBuilder:
                                        (_, _) => const SizedBox(width: 1),
                                    itemBuilder: (context, idx) {
                                      final labels = [
                                        'Simple',
                                        'Moderate',
                                        'Complex',
                                      ];
                                      return Card(
                                        elevation: 0,
                                        color: AppColors.cardRadioUnSelect,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                            right: 10,
                                            top: 0,
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Radio<int>(
                                                fillColor:
                                                    WidgetStateProperty.all(
                                                      const Color(0xFF084287),
                                                    ),
                                                value: idx,
                                                groupValue: _selectedComplexity,
                                                onChanged: null, // readOnly
                                              ),
                                              Text(
                                                labels[idx],
                                                style: const TextStyle(
                                                  fontSize: 12,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),

                                // Focus
                                CustomTitleFormText(text: "Focus"),
                                CustomPickerWidget(
                                  enabled: false,
                                  items: _itemsFocus,
                                  isLoading: false,
                                  error: null,
                                  selectedText: _selectedFocus?.nama ?? '',
                                  onSelect: (_) {},
                                  onRetry: () {},
                                ),

                                // Satisfaction / Rating
                                CustomTitleFormText(
                                  text: "Student Satisfaction with MiniCEX",
                                ),
                                RatingSelector(
                                  enabled: false,
                                  onChanged: (_) {},
                                  initialValue: ratingInitial,
                                ),

                                const SizedBox(height: 24),
                              ],
                            ),
                          ),
                        )),
          ),
        );
      },
    );
  }
}
