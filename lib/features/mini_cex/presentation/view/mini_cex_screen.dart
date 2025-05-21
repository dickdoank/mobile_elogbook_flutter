import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

import 'package:urolog/gen/assets.gen.dart';
import 'package:urolog/gen/colors.gen.dart';
import 'package:urolog/shared/common_widgets/custom_form_field.dart';
import 'package:urolog/shared/common_widgets/division_picker.dart';
import 'package:urolog/shared/common_widgets/gender_picker.dart';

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
              const SizedBox(height: 16),
              Padding(
                padding: EdgeInsets.zero,
                child: Text(
                  'Date',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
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
              const SizedBox(height: 10),
              Padding(
                padding: EdgeInsets.zero,
                child: Text(
                  'Time',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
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
              const SizedBox(height: 16),
              Text(
                "Division",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp),
              ),
              SizedBox(height: 4),
              DivisionPicker(
                title: "Select Division",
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
                  contentPadding: EdgeInsets.all(16.sp),
                ),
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
              const SizedBox(height: 16),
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
              SizedBox(height: 16),
              // Patient Name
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
                suffixIcon: Icon(Icons.people),
                validator: (v) => (v == null || v.isEmpty) ? "Required" : null,
              ),
              SizedBox(height: 16),
              // Patient Name
              Text(
                "Age",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp),
              ),
              SizedBox(height: 4),
              CustomFormField(
                controller: patientNameController,
                borderCOlor: AppColors.textInputBorder,
                fillColor: AppColors.textInputFill,
                hintText: "Enter Age",
                validator: (v) => (v == null || v.isEmpty) ? "Required" : null,
                inputType: TextInputType.number,
              ),
              SizedBox(height: 16),
              Text(
                "Gender",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp),
              ),
              SizedBox(height: 4),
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

              SizedBox(height: 16),
              Text(
                "Patient Type",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp),
              ),
              SizedBox(height: 4),
              GenderPicker(
                title: "Select Type",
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

              SizedBox(height: 16),
              Text(
                "Location",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp),
              ),
              SizedBox(height: 4),
              GenderPicker(
                title: "Select Type",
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

              SizedBox(height: 24),
            ],
            // Your content here
          ),
        ),
      ),
    );
  }
}
