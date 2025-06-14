import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/features/ppds/research/model/research_response_index.dart';
import 'package:urolog/gen/colors.gen.dart';
import 'package:urolog/shared/common_widgets/custom_form_field.dart';
import 'package:file_picker/file_picker.dart';

class ResearchDetailScreen extends StatefulWidget {
  final Datum datum;
  const ResearchDetailScreen({super.key, required this.datum});

  @override
  State<ResearchDetailScreen> createState() => _ResearchDetailScreenState();
}

class _ResearchDetailScreenState extends State<ResearchDetailScreen> {
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _attachmentController = TextEditingController();
  // DateTime? _selectedDate;
  String? _selectedAttachmentType; // 'file' or 'url'

  @override
  void initState() {
    super.initState();
    _dateController.text = widget.datum.inisiateDate;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(56),
        child: Container(
          decoration: const BoxDecoration(color: Color(0xFF084287)),
          child: SafeArea(
            child: SizedBox(
              height: 56,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Back button at left
                  Positioned(
                    left: 0,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                  ),
                  // Center title
                  Center(
                    child: Text(
                      'Research',
                      style: const TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Container(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  decoration: const BoxDecoration(
                    color: Color(0xFF084287),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.only(left: 20, bottom: 20, right: 20),
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(24.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                "Select Date",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.sp,
                                ),
                              ),
                              SizedBox(height: 4),
                              SizedBox(
                                width: double.infinity,
                                child: CustomFormField(
                                  isRead: true,
                                  borderCOlor: AppColors.textInputBorder,
                                  fillColor: AppColors.textInputFill,
                                  borderRadius: 10.sp,
                                  controller: _dateController,
                                  suffixIcon: GestureDetector(
                                    child: Icon(
                                      Icons.calendar_today,
                                      size: 21.sp,
                                      color: AppColors.c0C89BF,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 16.h),
                              Text(
                                "Research Title",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.sp,
                                ),
                              ),
                              SizedBox(height: 4),
                              SizedBox(
                                width: double.infinity,
                                child: CustomFormField(
                                  borderRadius: 10.sp,
                                  borderCOlor: AppColors.textInputBorder,
                                  fillColor: AppColors.textInputFill,
                                  textInputAction: TextInputAction.next,
                                  isRead: true,
                                  hintText: widget.datum.nama,
                                ),
                              ),
                              SizedBox(height: 16.h),
                              Text(
                                "Supervisor",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.sp,
                                ),
                              ),
                              SizedBox(height: 4),
                              SizedBox(
                                width: double.infinity,
                                child: CustomFormField(
                                  borderRadius: 10.sp,
                                  borderCOlor: AppColors.textInputBorder,
                                  fillColor: AppColors.textInputFill,
                                  textInputAction: TextInputAction.next,
                                  isRead: true,
                                  hintText: widget.datum.konsulen.nama,
                                ),
                              ),
                              SizedBox(height: 16.h),
                              Text(
                                "Attachments",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.sp,
                                ),
                              ),
                              SizedBox(height: 4),
                              SizedBox(
                                width: double.infinity,
                                child: CustomFormField(
                                  borderRadius: 10.sp,
                                  borderCOlor: AppColors.textInputBorder,
                                  fillColor: AppColors.textInputFill,
                                  textInputAction: TextInputAction.next,
                                  isRead: true,
                                  controller: _attachmentController,
                                  suffixIcon: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        icon: Icon(
                                          Icons.attach_file,
                                          size: 21.sp,
                                          color: AppColors.c0C89BF,
                                        ),
                                        onPressed: () async {
                                          FilePickerResult? result =
                                              await FilePicker.platform
                                                  .pickFiles();
                                          if (result != null &&
                                              result.files.isNotEmpty) {
                                            setState(() {
                                              _selectedAttachmentType = 'file';
                                              _attachmentController.text =
                                                  result.files.single.name;
                                            });
                                          }
                                        },
                                      ),
                                      IconButton(
                                        icon: Icon(
                                          Icons.link,
                                          size: 21.sp,
                                          color: AppColors.c0C89BF,
                                        ),
                                        onPressed: () async {
                                          String?
                                          url = await showDialog<String>(
                                            context: context,
                                            builder: (context) {
                                              final urlController =
                                                  TextEditingController();
                                              return AlertDialog(
                                                title: Text('Enter URL'),
                                                content: TextField(
                                                  controller: urlController,
                                                  decoration: InputDecoration(
                                                    hintText:
                                                        'Paste or type URL',
                                                  ),
                                                  autofocus: true,
                                                ),
                                                actions: [
                                                  TextButton(
                                                    onPressed:
                                                        () =>
                                                            Navigator.of(
                                                              context,
                                                            ).pop(),
                                                    child: Text('Cancel'),
                                                  ),
                                                  ElevatedButton(
                                                    onPressed:
                                                        () => Navigator.of(
                                                          context,
                                                        ).pop(
                                                          urlController.text,
                                                        ),
                                                    child: Text('Attach'),
                                                  ),
                                                ],
                                              );
                                            },
                                          );
                                          if (url != null &&
                                              url.trim().isNotEmpty) {
                                            setState(() {
                                              _selectedAttachmentType = 'url';
                                              _attachmentController.text =
                                                  url.trim();
                                            });
                                          }
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(24.0),
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      children:
                          List.generate(widget.datum.history.length, (i) {
                            String dateStr =
                                widget.datum.history[i].tanggalWaktu ?? '';
                            String datePart = '';
                            String timePart = '';
                            if (dateStr.contains(' ')) {
                              final parts = dateStr.split(' ');
                              datePart = parts[0];
                              timePart = parts.length > 1 ? parts[1] : '';
                            } else {
                              datePart = dateStr;
                            }
                            final isChecked =
                                widget.datum.history[i].statusId == '12';
                            return Container(
                              padding: EdgeInsets.symmetric(horizontal: 0),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Left: Checked icon
                                  Container(
                                    margin: EdgeInsets.only(right: 12, top: 0),
                                    width: 32,
                                    height: 60,
                                    child: Stack(
                                      alignment: Alignment.center,
                                      children: [
                                        if (i != 0 &&
                                            widget.datum.history[i].statusId ==
                                                '12')
                                          Positioned(
                                            top: 0,
                                            left: 15.5,
                                            right: 15.5,
                                            child: Container(
                                              width: 1.5,
                                              height: 30,
                                              color: Colors.grey[400],
                                            ),
                                          ),
                                        if (i !=
                                                widget.datum.history.length -
                                                    1 &&
                                            widget.datum.history[i].statusId ==
                                                '12')
                                          Positioned(
                                            bottom: 0,
                                            left: 15.5,
                                            right: 15.5,
                                            child: Container(
                                              width: 1.5,
                                              height: 30,
                                              color: Colors.grey[400],
                                            ),
                                          ),
                                        Positioned(
                                          top: 14,
                                          left: 0,
                                          right: 0,
                                          child: Container(
                                            width: 32,
                                            height: 32,
                                            decoration: BoxDecoration(
                                              color:
                                                  isChecked
                                                      ? Colors.green
                                                      : Colors.grey[400],
                                              shape: BoxShape.circle,
                                            ),
                                            child: Icon(
                                              Icons.check,
                                              color: Colors.white,
                                              size: 20,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  // Center: Date and description
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          datePart,
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14,
                                            color: Colors.black87,
                                          ),
                                        ),
                                        SizedBox(height: 2),
                                        Text(
                                          widget
                                                  .datum
                                                  .history[i]
                                                  .stateStatus
                                                  .desc ??
                                              '-',
                                          style: TextStyle(
                                            color: Colors.blueGrey[700],
                                            fontSize: 13,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  // Right: Time
                                  Container(
                                    margin: EdgeInsets.only(left: 8, top: 2),
                                    child: Text(
                                      timePart,
                                      style: TextStyle(
                                        color: Colors.blueGrey[600],
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        color: Colors.transparent,
        padding: EdgeInsets.symmetric(
          horizontal: 24.0,
          vertical: 16.0,
        ), // For nice spacing
        child: Row(
          children: [
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF084287),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () async {
                  final firstNon12 = widget.datum.history.firstWhere(
                    (h) => h.statusId != '12',
                  );
                  final TextEditingController descController =
                      TextEditingController(
                        text:
                            firstNon12 != null &&
                                    firstNon12.stateStatus.desc != null
                                ? firstNon12.stateStatus.desc
                                : '',
                      );
                  final TextEditingController freeTextController =
                      TextEditingController();
                  final result = await showDialog<bool>(
                    context: context,
                    barrierDismissible: false,
                    builder: (context) {
                      return AlertDialog(
                        title: const Text(
                          "Next Step",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 19,
                            height: 1.3,
                          ),
                        ),
                        content: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TextField(
                              controller: descController,
                              readOnly: true,
                              decoration: const InputDecoration(
                                labelText: 'Current Status Description',
                                border: OutlineInputBorder(),
                              ),
                            ),
                            const SizedBox(height: 16),
                            TextField(
                              controller: freeTextController,
                              decoration: const InputDecoration(
                                labelText: 'Next Step Notes',
                                border: OutlineInputBorder(),
                              ),
                              maxLines: 2,
                            ),
                          ],
                        ),
                        actionsAlignment: MainAxisAlignment.center,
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
                                      () => Navigator.of(context).pop(false),
                                  style: OutlinedButton.styleFrom(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(24),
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
                                  onPressed: () {
                                    final idx = widget.datum.history.indexWhere(
                                      (h) => h.statusId != '12',
                                    );
                                    if (idx != -1) {
                                      setState(() {
                                        widget.datum.history[idx].statusId =
                                            '12';
                                        widget
                                            .datum
                                            .history[idx]
                                            .tanggalWaktu = DateFormat(
                                          'yyyy-MM-dd HH:mm:ss',
                                        ).format(DateTime.now());
                                      });
                                    }
                                    Navigator.of(context).pop(true);
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.blue,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(24),
                                    ),
                                    elevation: 0,
                                    textStyle: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),
                                  child: const Text("Confirm Next Step"),
                                ),
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                  );
                  // No further dialog, just close after confirmation
                },
                child: const Text('Next Step'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
