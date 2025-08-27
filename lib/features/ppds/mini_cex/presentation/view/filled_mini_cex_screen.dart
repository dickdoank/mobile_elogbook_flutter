import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:urolog/gen/colors.gen.dart';
import 'package:urolog/shared/common_widgets/custom_form_field.dart';
import 'package:urolog/shared/common_widgets/custom_picker_api.dart';
import 'package:urolog/shared/common_widgets/division_picker.dart';
import 'package:urolog/shared/common_widgets/gender_picker.dart';
import 'package:urolog/shared/common_widgets/rating_selector.dart';
import 'package:urolog/shared/widgets/custom_app_bar.dart';
import 'package:urolog/shared/widgets/custom_title_form_text.dart';

import '../../../../../database/model/konsulen/konsulen_reqyest_model.dart';
import '../../../epa_assessment/data/services/konsulen_api.dart';

class FilledMiniCexScreen extends StatefulWidget {
  final int status;
  const FilledMiniCexScreen({super.key, required this.status});

  @override
  State<FilledMiniCexScreen> createState() => _FilledMiniCexScreenState();
}

class _FilledMiniCexScreenState extends State<FilledMiniCexScreen> {
  final TextEditingController timeController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController divisionSearchController =
      TextEditingController();
  final TextEditingController _supervisorSearchController =
      TextEditingController();
  final TextEditingController patientNameController = TextEditingController();
  final TextEditingController genderSearchController = TextEditingController();
  DateTime? _selectedDate;
  final int _selectedComplexity = 0;
  int? _selectedKonsulenId;
  bool? check2 = false;
  String? _selectedGenderCode;

  List<Map<String, String>> supervisorOptions = [];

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
          _supervisorSearchController.text = supervisorOptions.first['label']!;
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

  // Future<void> _pickTime() async {
  //   TimeOfDay? picked = await showTimePicker(
  //     context: context,
  //     initialTime: TimeOfDay.now(),
  //   );
  //   if (picked != null) {
  //     timeController.text = picked.format(context);
  //   }
  // }

  List<CustomPickerApi> _itemsLocation = [];
  bool _loadingLocation = true;
  String? _errorLocation;
  CustomPickerApi? _selectedLocation;

  List<CustomPickerApi> _itemsFocus = [];
  bool _loadingFocus = true;
  String? _errorFocus;
  CustomPickerApi? _selectedFocus;

  final List<CustomPickerApi> _itemsGender = [];
  final bool _loadingGender = true;
  String? _errorGender;
  CustomPickerApi? _selectedGender;

  Future<void> _fetchDataLocation() async {
    setState(() {
      _loadingLocation = true;
      _errorLocation = null;
    });

    try {
      await Future.delayed(const Duration(seconds: 1)); // Simulate delay

      // Mock response
      List<Map<String, dynamic>> responseData = [
        {'id': 1, 'nama': 'Inpatient Care'},
        {'id': 2, 'nama': 'Outpatient  Care'},
        {'id': 3, 'nama': 'Emergency  Room'},
        {'id': 4, 'nama': 'Etc'},
      ];

      setState(() {
        _itemsLocation =
            responseData.map((e) => CustomPickerApi.fromJson(e)).toList();
        _loadingLocation = false;
      });
    } catch (e) {
      setState(() {
        _errorLocation = "Failed to fetch items! (${e.toString()})";
        _loadingLocation = false;
      });
    }
  }

  Future<void> _fetchDataFocus() async {
    setState(() {
      _loadingFocus = true;
      _errorFocus = null;
    });

    try {
      await Future.delayed(const Duration(seconds: 1)); // Simulate delay

      // Mock response
      List<Map<String, dynamic>> responseData = [
        {'id': 1, 'nama': 'Collection'},
        {'id': 2, 'nama': 'Examination'},
        {'id': 3, 'nama': 'Diagnosis'},
        {'id': 4, 'nama': 'Treatment'},
        {'id': 5, 'nama': 'Follow-up'},
        {'id': 6, 'nama': 'Etc'},
      ];

      setState(() {
        _itemsFocus =
            responseData.map((e) => CustomPickerApi.fromJson(e)).toList();
        _loadingFocus = false;
      });
    } catch (e) {
      setState(() {
        _errorFocus = "Failed to fetch items! (${e.toString()})";
        _loadingFocus = false;
      });
    }
  }

  // Future<void> _fetchDataGender() async {
  //   setState(() {
  //     _loadingGender = true;
  //     _errorGender = null;
  //   });

  //   try {
  //     await Future.delayed(const Duration(seconds: 1)); // Simulate delay

  //     // Mock response
  //     List<Map<String, dynamic>> responseData = [
  //       {'id': 1, 'nama': 'Collection'},
  //       {'id': 2, 'nama': 'Examination'},
  //       {'id': 3, 'nama': 'Diagnosis'},
  //       {'id': 4, 'nama': 'Treatment'},
  //       {'id': 5, 'nama': 'Follow-up'},
  //       {'id': 6, 'nama': 'Etc'},
  //     ];

  //     setState(() {
  //       _itemsGender =
  //           responseData.map((e) => CustomPickerApi.fromJson(e)).toList();
  //       _loadingGender = false;
  //     });
  //   } catch (e) {
  //     setState(() {
  //       _errorGender = "Failed to fetch items! (${e.toString()})";
  //       _loadingGender = false;
  //     });
  //   }
  // }

  // Future<void> _showSearchDialog({
  //   required String title,
  //   required List<Map<String, String>> options,
  //   required TextEditingController controller,
  //   required void Function(Map<String, String>) onSelect,
  // }) async {
  //   String searchValue = '';
  //   List<Map<String, String>> filtered = [...options];

  //   await showDialog(
  //     context: context,
  //     builder: (BuildContext context) {
  //       return StatefulBuilder(
  //         builder: (ctx, setState) {
  //           return AlertDialog(
  //             title: Text(title),
  //             content: Column(
  //               mainAxisSize: MainAxisSize.min,
  //               children: [
  //                 TextField(
  //                   autofocus: true,
  //                   decoration: InputDecoration(
  //                     hintText: "Find ...",
  //                     prefixIcon: Icon(Icons.search),
  //                   ),
  //                   onChanged: (value) {
  //                     setState(() {
  //                       searchValue = value;
  //                       filtered =
  //                           options
  //                               .where(
  //                                 (e) => (e['label'] ?? '')
  //                                     .toLowerCase()
  //                                     .contains(searchValue.toLowerCase()),
  //                               )
  //                               .toList();
  //                     });
  //                   },
  //                 ),
  //                 SizedBox(height: 14),
  //                 SizedBox(
  //                   width: double.maxFinite,
  //                   height: 200,
  //                   child:
  //                       filtered.isEmpty
  //                           ? Center(child: Text("No results"))
  //                           : ListView.builder(
  //                             itemCount: filtered.length,
  //                             itemBuilder: (_, idx) {
  //                               return ListTile(
  //                                 title: Text(filtered[idx]['label'] ?? ''),
  //                                 onTap: () {
  //                                   onSelect(filtered[idx]);
  //                                   Navigator.of(context).pop();
  //                                 },
  //                               );
  //                             },
  //                           ),
  //                 ),
  //               ],
  //             ),
  //           );
  //         },
  //       );
  //     },
  //   );
  // }

  @override
  void initState() {
    super.initState();
    _fetchDataLocation();
    _fetchDataFocus();
    _loadKonsulen();
  }

  @override
  void dispose() {
    dateController.dispose();
    timeController.dispose();
    patientNameController.dispose();
    divisionSearchController.dispose();
    _supervisorSearchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                margin: const EdgeInsets.only(left: 0, right: 0),
                elevation: 0,
                color:
                    (widget.status == 0)
                        ? Colors.deepOrange.shade50
                        : (widget.status == 1)
                        ? Colors.green.shade50
                        : (widget.status == 2)
                        ? Colors.grey.shade50
                        : Colors.deepOrange.shade50,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Text(
                      (widget.status == 0)
                          ? 'To Be Assessed'
                          : (widget.status == 1)
                          ? 'Approved'
                          : (widget.status == 2)
                          ? 'Rejected'
                          : 'To Be Assessed',
                      style: const TextStyle(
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
                controller: dateController..text = '2024-06-01',
                suffixIcon: Icon(
                  Icons.calendar_today,
                  size: 21.sp,
                  color: AppColors.c0C89BF,
                ),
              ),
              CustomTitleFormText(text: "Time"),
              CustomFormField(
                controller: timeController..text = '09:00',
                borderCOlor: AppColors.textInputBorder,
                fillColor: AppColors.textInputFill,
                isRead: true,
                hintText: "Select time",
                suffixIcon: Icon(Icons.access_time),
                validator:
                    (v) => (v == null || v.isEmpty) ? "Time required" : null,
              ),
              CustomTitleFormText(text: "Division"),
              DivisionPicker(
                enabled: false,
                title: "Select Division",
                validator:
                    (s) => (s == null || s.trim().isEmpty) ? 'Required' : null,
                selectedDivisionText: 'Urology',
                onSelect: (Division division) {},
                // disables selection
              ),
              CustomTitleFormText(text: "Supervisor Name"),
              CustomFormField(
                controller: _supervisorSearchController..text = 'Dr. Ahmed Ali',
                borderCOlor: AppColors.textInputBorder,
                fillColor: AppColors.textInputFill,
                hintText: 'Search supervisor',
                isRead: true,
                validator:
                    (s) => (s == null || s.trim().isEmpty) ? 'Required' : null,
                prefixIcon: Icon(Icons.search),
              ),
              CustomTitleFormText(text: "Patient Name"),
              CustomFormField(
                controller: patientNameController..text = 'John Smith',
                borderCOlor: AppColors.textInputBorder,
                fillColor: AppColors.textInputFill,
                hintText: "Enter patient name",
                isRead: true,
                suffixIcon: Icon(Icons.people),
                validator: (v) => (v == null || v.isEmpty) ? "Required" : null,
              ),
              CustomTitleFormText(text: "Age"),
              CustomFormField(
                controller: TextEditingController(text: '45'),
                borderCOlor: AppColors.textInputBorder,
                fillColor: AppColors.textInputFill,
                hintText: "Enter Age",
                isRead: true,
                validator: (v) => (v == null || v.isEmpty) ? "Required" : null,
                inputType: TextInputType.number,
              ),
              CustomTitleFormText(text: "Gender"),
              GenderPicker(
                enabled: false,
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
                    (s) => (s == null || s.trim().isEmpty) ? 'Required' : null,
                selectedGenderText: 'Male',
                onSelect: (code) {
                  // code akan 'L' atau 'P'
                  // simpan ke state untuk dikirim ke API
                  _selectedGenderCode = code;
                },
                // disables selection
              ),
              CustomTitleFormText(text: "Patient Type"),
              CustomPickerWidget(
                enabled: false,
                items: _itemsGender,
                isLoading: false,
                error: null,

                selectedText: 'Inpatient Care',
                onSelect: (CustomPickerApi item) {},
                onRetry: () {},
                // disables selection
              ),
              CustomTitleFormText(text: "Location"),
              CustomPickerWidget(
                enabled: false,
                items: _itemsLocation,
                isLoading: false,
                error: null,

                selectedText: 'Outpatient Care',
                onSelect: (CustomPickerApi item) {},
                onRetry: () {},
              ),
              CustomTitleFormText(text: "Level of complexity"),
              SizedBox(
                height: 50,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: 3,
                  separatorBuilder: (_, _) => SizedBox(width: 1),
                  itemBuilder: (context, idx) {
                    final labels = ['Simple', 'Moderate', 'Complex'];
                    return Card(
                      elevation: 0,
                      color:
                          idx == 2
                              ? AppColors.cardRadioUnSelect
                              : AppColors.cardRadioUnSelect,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(right: 10, top: 0),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Radio<int>(
                              fillColor: WidgetStateProperty.all(
                                const Color(0xFF084287),
                              ),
                              value: idx,
                              groupValue: 2, // always select 'Complex'
                              onChanged: null, // disables selection
                            ),
                            Text(
                              labels[idx],
                              style: const TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              CustomTitleFormText(text: "Focus"),
              CustomPickerWidget(
                enabled: false,
                items: _itemsFocus,
                isLoading: false,
                error: null,

                selectedText: 'Diagnosis',
                onSelect: (CustomPickerApi item) {},
                onRetry: () {},
              ),
              CustomTitleFormText(text: "Student Satisfaction with MiniCEX"),
              RatingSelector(
                enabled: false,
                onChanged: (int value) {},
                initialValue: 5,

                // disables rating
              ),

              SizedBox(height: 24),

              // Filled Evaluation Items Section
            ],
            // Your content here
          ),
        ),
      ),
    );
  }
}
