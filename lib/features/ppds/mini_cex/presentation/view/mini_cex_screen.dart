import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:urolog/app/router/config/route_extention.dart';

import 'package:urolog/gen/assets.gen.dart';
import 'package:urolog/gen/colors.gen.dart';
import 'package:urolog/shared/common_widgets/custom_form_field.dart';
import 'package:urolog/shared/common_widgets/custom_picker_api.dart';
import 'package:urolog/shared/common_widgets/division_picker.dart';
import 'package:urolog/shared/common_widgets/gender_picker.dart';
import 'package:urolog/shared/common_widgets/rating_selector.dart';
import 'package:urolog/shared/widgets/custom_title_form_text.dart';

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
  final TextEditingController supervisorSearchController =
      TextEditingController();
  final TextEditingController patientNameController = TextEditingController();
  final TextEditingController genderSearchController = TextEditingController();
  DateTime? _selectedDate;
  int _selectedComplexity = 0;
  bool? check2 = false;

  final List<Map<String, String>> supervisorOptions = [
    {'id': '1', 'label': 'Dr. Ahmed Ali'},
    {'id': '2', 'label': 'Dr. Sara Khan'},
    {'id': '3', 'label': 'Dr. Chen Lee'},
    {'id': '4', 'label': 'Dr. Markus Z.'},
  ];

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

  List<CustomPickerApi> _itemsLocation = [];
  bool _loadingLocation = true;
  String? _errorLocation;
  CustomPickerApi? _selectedLocation;

  List<CustomPickerApi> _itemsFocus = [];
  bool _loadingFocus = true;
  String? _errorFocus;
  CustomPickerApi? _selectedFocus;

  List<CustomPickerApi> _itemsGender = [];
  bool _loadingGender = true;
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

  Future<void> _fetchDataGender() async {
    setState(() {
      _loadingGender = true;
      _errorGender = null;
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
        _itemsGender =
            responseData.map((e) => CustomPickerApi.fromJson(e)).toList();
        _loadingGender = false;
      });
    } catch (e) {
      setState(() {
        _errorGender = "Failed to fetch items! (${e.toString()})";
        _loadingGender = false;
      });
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
  void initState() {
    super.initState();
    _fetchDataLocation();
    _fetchDataFocus();
  }

  @override
  void dispose() {
    dateController.dispose();
    timeController.dispose();
    patientNameController.dispose();
    divisionSearchController.dispose();
    supervisorSearchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Mini Clinical Evaluation Exercise',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        leading: IconButton(
          icon: SvgPicture.asset(Assets.icons.backNavigator),
          onPressed: () {
            Navigator.of(context).pop();
            // NavigationScreen();
          },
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
                      'Exam number 1',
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
              DivisionPicker(
                title: "Select Division",
                validator:
                    (s) => (s == null || s.trim().isEmpty) ? 'Required' : null,
                selectedDivisionText: divisionSearchController.text,
                onSelect: (selectedProcedure) {
                  setState(() {
                    divisionSearchController.text =
                        selectedProcedure
                            .nama; // or keep the whole object if needed!
                  });
                  // Optionally save selectedProcedure.id, etc. as part of your form state.
                },
              ),
              CustomTitleFormText(text: "Supervisor Name"),
              GestureDetector(
                onTap:
                    () => _showSearchDialog(
                      title: "Select Supervisor",
                      options: supervisorOptions,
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
                            (s == null || s.trim().isEmpty) ? 'Required' : null,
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
                validator: (v) => (v == null || v.isEmpty) ? "Required" : null,
              ),
              CustomTitleFormText(text: "Age"),
              CustomFormField(
                controller: patientNameController,
                borderCOlor: AppColors.textInputBorder,
                fillColor: AppColors.textInputFill,
                hintText: "Enter Age",
                validator: (v) => (v == null || v.isEmpty) ? "Required" : null,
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
                    (s) => (s == null || s.trim().isEmpty) ? 'Required' : null,
                selectedGenderText: genderSearchController.text,
                onSelect: (selectedProcedure) {
                  setState(() {
                    genderSearchController.text =
                        selectedProcedure
                            .nama; // or keep the whole object if needed!
                  });
                  // Optionally save selectedProcedure.id, etc. as part of your form state.
                },
              ),
              CustomTitleFormText(text: "Patient Type"),
              CustomPickerWidget(
                items: _itemsGender,
                isLoading: _loadingGender,
                error: _errorGender,
                onRetry: _fetchDataGender,
                selectedText: _selectedGender?.nama,
                onSelect: (item) {
                  setState(() => _selectedGender = item);
                },
              ),
              CustomTitleFormText(text: "Location"),
              CustomPickerWidget(
                items: _itemsLocation,
                isLoading: _loadingLocation,
                error: _errorLocation,
                onRetry: _fetchDataLocation,
                selectedText: _selectedLocation?.nama,
                onSelect: (item) {
                  setState(() => _selectedLocation = item);
                },
              ),
              CustomTitleFormText(text: "Level of complexity"),
              SizedBox(
                height: 50,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: 3,
                  separatorBuilder: (_, __) => SizedBox(width: 1),
                  itemBuilder: (context, idx) {
                    final labels = ['Simple', 'Moderate', 'Complex'];
                    return GestureDetector(
                      onTap: () => setState(() => _selectedComplexity = idx),
                      child: Card(
                        elevation: 0,
                        color:
                            _selectedComplexity == idx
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
                                ), // Corrected
                                value: idx,
                                groupValue: _selectedComplexity,
                                onChanged:
                                    (v) => setState(
                                      () => _selectedComplexity = v!,
                                    ),
                              ),
                              Text(
                                labels[idx],
                                style: const TextStyle(fontSize: 12),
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
              CustomPickerWidget(
                items: _itemsFocus,
                isLoading: _loadingFocus,
                error: _errorFocus,
                onRetry: _fetchDataFocus,
                selectedText: _selectedFocus?.nama,
                onSelect: (item) {
                  setState(() => _selectedFocus = item);
                },
              ),
              CustomTitleFormText(text: "Student Satisfaction with MiniCEX"),
              RatingSelector(
                onChanged: (value) {
                  print("Selected rating: $value");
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
                                            borderRadius: BorderRadius.circular(
                                              24,
                                            ),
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
                                          style: TextStyle(color: Colors.black),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    SizedBox(
                                      width: 100,
                                      height: 40,
                                      child: ElevatedButton(
                                        onPressed:
                                            () =>
                                                Navigator.of(context).pop(true),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.blue,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              24,
                                            ),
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
                                            borderRadius: BorderRadius.circular(
                                              24,
                                            ),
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
                    padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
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
    );
  }
}
