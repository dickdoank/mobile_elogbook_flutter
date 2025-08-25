// lib/features/ppds/research/presentation/screen/research_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:file_picker/file_picker.dart';
import 'package:urolog/gen/colors.gen.dart';
import 'package:urolog/shared/common_widgets/custom_form_field.dart';

import '../view_model/research_detail_view_model.dart'; // VM yg muat detail

class ResearchDetailScreen extends StatefulWidget {
  final String slug;
  const ResearchDetailScreen({super.key, required this.slug});

  @override
  State<ResearchDetailScreen> createState() => _ResearchDetailScreenState();
}

class _ResearchDetailScreenState extends State<ResearchDetailScreen> {
  final _dateController = TextEditingController();
  final _attachmentController = TextEditingController();
  String? _selectedAttachmentType; // 'file' | 'url'

  @override
  void dispose() {
    _dateController.dispose();
    _attachmentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ResearchDetailViewModel()..initDetail(widget.slug),
      child: Consumer<ResearchDetailViewModel>(
        builder: (context, vm, _) {
          // sinkronkan tanggal ke controller kalau data sudah ada
          if (!vm.isLoading && vm.detail.data != null) {
            _dateController.text = DateFormat(
              'yyyy-MM-dd',
            ).format(vm.detail.data!.inisiateDate);
          }

          return Scaffold(
            appBar: AppBar(
              title: const Text(
                'Research',
                style: TextStyle(color: Colors.white),
              ),
              backgroundColor: const Color(0xFF084287),
              leading: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
            body: SafeArea(
              child: Builder(
                builder: (_) {
                  if (vm.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (vm.error != null) {
                    return Center(child: Text('Error: ${vm.error}'));
                  }
                  final d = vm.detail.data; // ResearchDetailData?
                  if (d == null) {
                    return const Center(child: Text('No data'));
                  }

                  return SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        // 📅 Date
                        CustomFormField(
                          isRead: true,
                          borderCOlor: AppColors.textInputBorder,
                          fillColor: AppColors.textInputFill,
                          borderRadius: 10.sp,
                          controller: _dateController,
                          suffixIcon: Icon(
                            Icons.calendar_today,
                            size: 21.sp,
                            color: AppColors.c0C89BF,
                          ),
                        ),
                        SizedBox(height: 16.h),

                        // 📖 Title
                        CustomFormField(isRead: true, hintText: d.nama),
                        SizedBox(height: 16.h),

                        // 👨‍🏫 Konsulen
                        CustomFormField(isRead: true, hintText: d.konsulenNama),
                        SizedBox(height: 16.h),

                        // 📎 Attachment
                        CustomFormField(
                          controller: _attachmentController,
                          isRead: true,
                          hintText: 'Attachment',
                          suffixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.attach_file),
                                onPressed: () async {
                                  final result =
                                      await FilePicker.platform.pickFiles();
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
                                icon: const Icon(Icons.link),
                                onPressed: () async {
                                  final url = await showDialog<String>(
                                    context: context,
                                    builder: (context) {
                                      final controller =
                                          TextEditingController();
                                      return AlertDialog(
                                        title: const Text('Enter URL'),
                                        content: TextField(
                                          controller: controller,
                                          decoration: const InputDecoration(
                                            hintText: 'Paste or type URL',
                                          ),
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed:
                                                () =>
                                                    Navigator.of(context).pop(),
                                            child: const Text('Cancel'),
                                          ),
                                          ElevatedButton(
                                            onPressed:
                                                () => Navigator.of(
                                                  context,
                                                ).pop(controller.text),
                                            child: const Text('Attach'),
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                  if (url != null && url.trim().isNotEmpty) {
                                    setState(() {
                                      _selectedAttachmentType = 'url';
                                      _attachmentController.text = url.trim();
                                    });
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 24.h),

                        // 📜 History Timeline
                        Column(
                          children:
                              d.history.map((h) {
                                final dateStr =
                                    (h.tanggalWaktu != null)
                                        ? DateFormat(
                                          'yyyy-MM-dd HH:mm',
                                        ).format(h.tanggalWaktu!)
                                        : '-';
                                final isChecked = h.stateStatusId == '12';
                                return ListTile(
                                  leading: Icon(
                                    Icons.check_circle,
                                    color:
                                        isChecked ? Colors.green : Colors.grey,
                                  ),
                                  title: Text(h.statusName),
                                  subtitle: Text(dateStr),
                                  trailing: Text(h.state),
                                );
                              }).toList(),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
