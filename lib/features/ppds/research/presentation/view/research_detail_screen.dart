import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

// ganti sesuai project kamu:
import 'package:urolog/gen/colors.gen.dart';
import 'package:urolog/shared/common_widgets/custom_form_field.dart';

import '../../model/research_detail_response_model.dart';
import '../view_model/research_detail_view_model.dart';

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
  File? _pickedFile;

  @override
  void dispose() {
    _dateController.dispose();
    _attachmentController.dispose();
    super.dispose();
  }

  History? nextUndone(List<History> hs) {
    final idx = hs.indexWhere((h) => h.tanggalWaktu == null);
    return (idx == -1) ? null : hs[idx];
  }

  int nextUndoneIndex(List<History> hs) {
    return hs.indexWhere(
      (h) => h.tanggalWaktu == null,
    ); // -1 kalau semua selesai
  }

  int completedCount(List<History> hs) =>
      hs.where((h) => h.tanggalWaktu != null).length;
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create:
          (_) =>
              ResearchDetailViewModel()
                ..initDetail(widget.slug)
                ..fetchDefaultStepStatusForPPDS(),
      child: Consumer<ResearchDetailViewModel>(
        builder: (context, vm, _) {
          // sinkronkan tanggal ke controller bila data siap
          final d = vm.detail;
          if (!vm.isLoading && d != null) {
            _dateController.text =
                d.data.inisiateDate == null
                    ? ''
                    : DateFormat('yyyy-MM-dd').format(d.data.inisiateDate!);
          }
          final canSubmit = !vm.isLoading && d.data.history.isNotEmpty;
          final int activeIdx = nextUndoneIndex(d.data.history); // 0-based
          final bool allDone = activeIdx == -1;
          final totalSteps = d.data.history.length; // jumlah step
          final doneSteps =
              d.data.history.where((h) => h.tanggalWaktu != null).length;

          final canEditAttachment = !allDone && (activeIdx == totalSteps - 1);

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
                  if (d == null) {
                    return const Center(child: Text('No data'));
                  }

                  return SingleChildScrollView(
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
                            padding: const EdgeInsets.only(
                              left: 20,
                              bottom: 20,
                              right: 20,
                            ),
                            child: Card(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(24.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    // Date
                                    Text(
                                      "Select Date",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14.sp,
                                      ),
                                    ),
                                    SizedBox(height: 4),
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

                                    // Research Title
                                    Text(
                                      "Research Title",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14.sp,
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    CustomFormField(
                                      isRead: true,
                                      hintText: d.data.nama,
                                      borderRadius: 10.sp,
                                      borderCOlor: AppColors.textInputBorder,
                                      fillColor: AppColors.textInputFill,
                                    ),
                                    SizedBox(height: 16.h),

                                    // Supervisor
                                    Text(
                                      "Supervisor",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14.sp,
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    CustomFormField(
                                      isRead: true,
                                      hintText: d.data.konsulenNama,
                                      borderRadius: 10.sp,
                                      borderCOlor: AppColors.textInputBorder,
                                      fillColor: AppColors.textInputFill,
                                    ),
                                    SizedBox(height: 16.h),

                                    Text(
                                      "Attachments",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14.sp,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    CustomFormField(
                                      isRead:
                                          !canEditAttachment, // ✅ hanya editable di step 4
                                      controller: _attachmentController,
                                      borderRadius: 10.sp,
                                      borderCOlor: AppColors.textInputBorder,
                                      fillColor: AppColors.textInputFill,
                                      suffixIcon: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          IconButton(
                                            icon: Icon(
                                              Icons.attach_file,
                                              size: 21.sp,
                                              color: AppColors.c0C89BF,
                                            ),
                                            onPressed:
                                                canEditAttachment
                                                    ? () async {
                                                      final result =
                                                          await FilePicker
                                                              .platform
                                                              .pickFiles();
                                                      if (result != null &&
                                                          result
                                                              .files
                                                              .isNotEmpty) {
                                                        final f =
                                                            result.files.single;
                                                        setState(() {
                                                          _selectedAttachmentType =
                                                              'file';
                                                          _attachmentController
                                                              .text = f.name;
                                                          _pickedFile =
                                                              (f.path != null)
                                                                  ? File(
                                                                    f.path!,
                                                                  )
                                                                  : null;
                                                        });
                                                      }
                                                    }
                                                    : null, // ❌ disabled di step 1–3
                                          ),
                                        ],
                                      ),
                                    ),
                                    if (!canEditAttachment)
                                      Padding(
                                        padding: const EdgeInsets.only(top: 6),
                                        child: Text(
                                          'Attachment hanya dapat diunggah pada langkah terakhir.',
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.blueGrey[600],
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),

                        // Timeline
                        Padding(
                          padding: const EdgeInsets.all(24.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                'Status Research',
                                style: TextTheme.of(context).bodyMedium!
                                    .copyWith(fontWeight: FontWeight.bold),
                              ),
                              Column(
                                children:
                                    d.data.history.asMap().entries.map((entry) {
                                      final i = entry.key;
                                      final h = entry.value;

                                      final done =
                                          h.tanggalWaktu !=
                                          null; // ✅ ini penentu hijau/abu
                                      final dateStr =
                                          h.tanggalWaktu == null
                                              ? '-'
                                              : DateFormat(
                                                'yyyy-MM-dd HH:mm',
                                              ).format(h.tanggalWaktu!);

                                      return Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          // bullet
                                          SizedBox(
                                            width: 32,
                                            height: 60,
                                            child: Stack(
                                              alignment: Alignment.center,
                                              children: [
                                                Positioned(
                                                  top: 14,
                                                  left: 0,
                                                  right: 0,
                                                  child: Container(
                                                    width: 32,
                                                    height: 32,
                                                    decoration: BoxDecoration(
                                                      color:
                                                          done
                                                              ? Colors.green
                                                              : Colors
                                                                  .grey[400],
                                                      shape: BoxShape.circle,
                                                    ),
                                                    child: Icon(
                                                      done
                                                          ? Icons.check
                                                          : Icons.circle,
                                                      color: Colors.white,
                                                      size: 18,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                          // teks
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Step ${i + 1}',
                                                  style: const TextStyle(
                                                    fontWeight: FontWeight.w600,
                                                    color: Colors.black87,
                                                  ),
                                                ),
                                                const SizedBox(height: 2),
                                                Text(
                                                  h.statusName,
                                                  style: TextStyle(
                                                    color: Colors.blueGrey[700],
                                                    fontSize: 13,
                                                  ),
                                                ),
                                                if (done)
                                                  Text(
                                                    dateStr,
                                                    style: TextStyle(
                                                      color:
                                                          Colors.blueGrey[500],
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      );
                                    }).toList(),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Bottom: Next Step
            bottomNavigationBar: Container(
              color: Colors.transparent,
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 16.0,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF084287),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () async {
                        // (opsional) preview note sebelum mark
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
                              content: const Text(
                                "Confirm to mark the next step as completed.",
                                textAlign: TextAlign.center,
                              ),
                              actionsAlignment: MainAxisAlignment.center,
                              actions: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    OutlinedButton(
                                      onPressed:
                                          () =>
                                              Navigator.of(context).pop(false),
                                      style: OutlinedButton.styleFrom(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            24,
                                          ),
                                        ),
                                        backgroundColor: Colors.grey[300],
                                        side: BorderSide.none,
                                      ),
                                      child: const Text(
                                        "Back",
                                        style: TextStyle(color: Colors.black),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    // ====== di build() - bagian tombol ======
                                    ElevatedButton(
                                      onPressed:
                                          canSubmit
                                              ? () async {
                                                final target = nextUndone(
                                                  d.data.history,
                                                );
                                                if (target == null) {
                                                  // semua sudah selesai
                                                  ScaffoldMessenger.of(
                                                    context,
                                                  ).showSnackBar(
                                                    const SnackBar(
                                                      content: Text(
                                                        'All steps already completed',
                                                      ),
                                                    ),
                                                  );
                                                  Navigator.of(context).pop();
                                                  return;
                                                }

                                                final stepId =
                                                    vm.defaultStepStatusId ??
                                                    12; // dari setup
                                                final resp = await vm.updateHistory(
                                                  historyId: target.id,
                                                  stepStatusId: stepId,
                                                  tanggalWaktu: DateTime.now(),
                                                  desc:
                                                      _attachmentController
                                                              .text
                                                              .isNotEmpty
                                                          ? _attachmentController
                                                              .text
                                                          : target.desc,
                                                  file:
                                                      canEditAttachment
                                                          ? _pickedFile
                                                          : null,
                                                  slugToRefresh: widget.slug,
                                                );

                                                if (!mounted) return;

                                                if (resp != null &&
                                                    (resp.status == 200 ||
                                                        resp.status == 201)) {
                                                  ScaffoldMessenger.of(
                                                    context,
                                                  ).showSnackBar(
                                                    SnackBar(
                                                      content: Text(
                                                        resp.statusMessage,
                                                      ),
                                                    ),
                                                  );
                                                  setState(() {
                                                    _pickedFile = null;
                                                    _selectedAttachmentType =
                                                        null;
                                                    _attachmentController
                                                        .clear();
                                                  });
                                                } else {
                                                  ScaffoldMessenger.of(
                                                    context,
                                                  ).showSnackBar(
                                                    SnackBar(
                                                      content: Text(
                                                        vm.error ??
                                                            'Update failed',
                                                      ),
                                                    ),
                                                  );
                                                }

                                                Navigator.of(context).pop();
                                              }
                                              : null,
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.blue,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            24,
                                          ),
                                        ),
                                        elevation: 0,
                                      ),
                                      child: const Text("Confirm Next Step"),
                                    ),
                                  ],
                                ),
                              ],
                            );
                          },
                        );

                        // if (result == true && mounted) {
                        //   // Update lokal via VM (kalau perlu, panggil API update status di sini juga)
                        //   context
                        //       .read<ResearchDetailViewModel>()
                        //       .markNextStepAsDone();
                        // }
                      },
                      child: const Text('Next Step'),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
