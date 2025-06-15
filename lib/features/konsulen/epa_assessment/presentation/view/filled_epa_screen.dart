import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/gen/colors.gen.dart';
import 'package:urolog/shared/common_widgets/custom_form_field.dart';
import 'package:urolog/shared/common_widgets/custom_procedure.dart';

class FilledEpaScreen extends StatefulWidget {
  const FilledEpaScreen({super.key});

  @override
  State<FilledEpaScreen> createState() => _FilledEpaScreenState();
}

class _FilledEpaScreenState extends State<FilledEpaScreen> {
  final _formKey = GlobalKey<FormState>();
  int? _selectedImageCardIdx;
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

  @override
  void initState() {
    super.initState();
    // Sample data
    dateController.text = '2024-06-01';
    timeController.text = '09:30';
    patientNameController.text = 'John Doe';
    medicalRecordController.text = 'MR123456';
    procedureSearchController.text = 'Appendectomy';
    supervisorSearchController.text = 'dr. Andi Nugraha, Sp.U';
    selfReflectionController.text =
        'I performed the procedure with confidence and minimal supervision.';
    _selectedImageCardIdx = 0;
    _selectedComplexity = 1;
    _selectedEntrustment = 2;
  }

  // Sample data (Replace with real data connection as needed)
  final List<Map<String, String>> procedureOptions = [
    {'id': '1', 'label': 'Appendectomy'},
    {'id': '2', 'label': 'Cystoscopy'},
    {'id': '3', 'label': 'Vasectomy'},
    {'id': '4', 'label': 'Nephrectomy'},
  ];

  final List<Map<String, String>> supervisorOptions = [
    {'id': '1', 'label': 'dr. Andi Nugraha, Sp.U'},
    {'id': '2', 'label': 'dr. Clara Sari, Sp.KJ'},
    {'id': '3', 'label': 'dr. Hadi Pratama, Sp.PD'},
  ];

  // State for complexity & entrustment (radio lists)
  int _selectedComplexity = 0;
  int _selectedEntrustment = 0;

  // Card list with images
  final List<Map<String, String>> imageCards = [
    {
      'image':
          'https://e-loogbook.devapbatech.com/uploads/group_tindakan_images/1746622311_0c7be8419588a31bed6ff4231e1026560fceb676.png',
      'label': 'Laparoscopy and Robotic Surgery',
    },
    {
      'image':
          'https://e-loogbook.devapbatech.com/uploads/group_tindakan_images/1746622149_51e7f6085f42fa4886498704e49a46ba125fa255.png',
      'label': 'Endoscopy',
    },
    {
      'image':
          'https://e-loogbook.devapbatech.com/uploads/group_tindakan_images/1746622232_76129ac57de9329ea780f743e014111885d5feab.png',
      'label': 'Open Surgery',
    },
    {
      'image':
          'https://e-loogbook.devapbatech.com/uploads/group_tindakan_images/1746670300_c7b8f9bd306294aa62d5d3cdd9554f0a4d36b4d1.png',
      'label': 'Other',
    },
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
    medicalRecordController.dispose();
    procedureSearchController.dispose();
    supervisorSearchController.dispose();
    selfReflectionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Procedure Log'),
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
                  suffixIcon: Icon(Icons.calendar_today),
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
                  suffixIcon: Icon(Icons.access_time),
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
                  isRead: true,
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
                  isRead: true,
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
                AbsorbPointer(
                  child: ProcedurePicker(
                    title: "Select Procedure",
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
                    onSelect: (_) {},
                  ),
                ),

                SizedBox(height: 20),
                // Card list: image+text (horizontal)
                SizedBox(
                  height: 120,
                  child: AbsorbPointer(
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: imageCards.length,
                      separatorBuilder: (_, __) => SizedBox(width: 14),
                      itemBuilder: (context, idx) {
                        final c = imageCards[idx];
                        final isSelected = _selectedImageCardIdx == idx;
                        return SizedBox(
                          width: 110,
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
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(12),
                                    ),
                                    child: Image.network(
                                      c['image']!,
                                      width: 110,
                                      height: 70,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  padding: EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.vertical(
                                      bottom: Radius.circular(12),
                                    ),
                                    color:
                                        isSelected
                                            ? AppColors.textInputFill
                                            : Colors.white,
                                  ),
                                  child: Text(
                                    c['label']!,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 13,
                                      color:
                                          isSelected
                                              ? Colors.black
                                              : Colors.black,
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
                        );
                      },
                    ),
                  ),
                ),
                SizedBox(height: 22),
                // Level of complexity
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
                  child: AbsorbPointer(
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: 3,
                      separatorBuilder: (_, __) => SizedBox(width: 10),
                      itemBuilder: (context, idx) {
                        final labels = ['Simple', 'Moderate', 'Complex'];
                        return Card(
                          color:
                              _selectedComplexity == idx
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
                                  groupValue: _selectedComplexity,
                                  onChanged: null,
                                ),
                                Text(
                                  labels[idx],
                                  style: const TextStyle(fontSize: 13),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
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
                  child: AbsorbPointer(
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
                        return Card(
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
                                  onChanged: null,
                                ),
                                Text(
                                  labels[idx],
                                  style: const TextStyle(fontSize: 13),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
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
                AbsorbPointer(
                  child: CustomFormField(
                    controller: supervisorSearchController,
                    borderCOlor: AppColors.textInputBorder,
                    fillColor: AppColors.textInputFill,
                    hintText: 'Search supervisor',
                    isRead: true,
                    validator:
                        (s) =>
                            (s == null || s.trim().isEmpty) ? 'Required' : null,
                    prefixIcon: Icon(Icons.search),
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
                  isRead: true,
                  // No validator here, so it's optional
                ),
                SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
