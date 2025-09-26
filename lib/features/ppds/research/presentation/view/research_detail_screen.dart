// lib/features/ppds/research/presentation/view/research_detail_screen.dart
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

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
    return hs.indexWhere((h) => h.tanggalWaktu == null);
  }

  /// Syarat boleh next: step aktif punya stateStatusId == '18'
  bool _isEligibleToNext(History? activeStep) {
    return activeStep?.stateStatusId == '18';
  }

  bool _isUrl(String? text) {
    if (text == null || text.isEmpty) return false;
    final t = text.trim().toLowerCase();
    return t.startsWith('http://') || t.startsWith('https://');
  }

  String _extractFileName(String path) {
    // untuk tampilan nama file lokal
    return path.split('/').last;
  }

  Future<void> _openUrl(String url) async {
    if (!_isUrl(url)) return;
    final uri = Uri.tryParse(url);
    if (uri == null) return;
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tidak bisa membuka tautan')),
      );
    }
  }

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
          if (vm.isLoading) {
            return const Scaffold(
              body: SafeArea(child: Center(child: CircularProgressIndicator())),
            );
          }
          if (vm.error != null) {
            return Scaffold(
              appBar: AppBar(
                title: const Text(
                  'Research',
                  style: TextStyle(color: Colors.white),
                ),
                backgroundColor: const Color(0xFF084287),
              ),
              body: SafeArea(child: Center(child: Text('Error: ${vm.error}'))),
            );
          }

          final ResearchDetailResponseModel d = vm.detail;

          // Sinkron tanggal (aman null -> epoch 0)
          final initDate = d.data.inisiateDate;
          _dateController.text =
              (initDate.millisecondsSinceEpoch == 0)
                  ? ''
                  : DateFormat('yyyy-MM-dd').format(initDate);

          // Hitung step aktif
          final histories = d.data.history;
          final activeIdx = nextUndoneIndex(histories);
          final bool allDone = activeIdx == -1;
          final History? activeStep = nextUndone(histories);

          final totalSteps = histories.length;
          final onStep1 = (!allDone && activeIdx == 0);
          final onStep2or3 = (!allDone && (activeIdx == 1 || activeIdx == 2));
          final onStep4 = (!allDone && activeIdx == totalSteps - 1);

          // === ISI FIELD ATTACHMENT DI DALAM FORM ===
          final serverLink = d.data.fileLink ?? '';
          String fieldText = '';
          if (_pickedFile != null) {
            fieldText = _extractFileName(_pickedFile!.path);
          } else if (serverLink.isNotEmpty) {
            // tampilkan URL penuh dari server DI DALAM FIELD
            fieldText = serverLink;
          }
          if (_attachmentController.text != fieldText) {
            _attachmentController.text = fieldText;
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
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Header Card
                    Container(
                      decoration: const BoxDecoration(
                        color: Color(0xFF084287),
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(30),
                          bottomRight: Radius.circular(30),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(24.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Date
                                Text(
                                  "Select Date",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14.sp,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                CustomFormField(
                                  isRead: true,
                                  controller: _dateController,
                                  borderCOlor: AppColors.textInputBorder,
                                  fillColor: AppColors.textInputFill,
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
                                const SizedBox(height: 4),
                                CustomFormField(
                                  isRead: true,
                                  hintText: d.data.nama,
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
                                const SizedBox(height: 4),
                                CustomFormField(
                                  isRead: true,
                                  hintText: d.data.konsulenNama ?? '',
                                  borderCOlor: AppColors.textInputBorder,
                                  fillColor: AppColors.textInputFill,
                                ),
                                SizedBox(height: 16.h),

                                // Attachments (di dalam field, tanpa teks bawah)
                                Text(
                                  "Attachments",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14.sp,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                CustomFormField(
                                  isRead: onStep1, // Step 1: read-only
                                  controller: _attachmentController,
                                  // tidak pakai hint "edit" atau sejenisnya
                                  hintText: null,
                                  borderCOlor: AppColors.textInputBorder,
                                  fillColor: AppColors.textInputFill,

                                  suffixIcon: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      // tombol Open muncul jika konten field adalah URL
                                      if (_isUrl(_attachmentController.text))
                                        IconButton(
                                          tooltip: 'Open',
                                          icon: const Icon(Icons.open_in_new),
                                          onPressed:
                                              () => _openUrl(
                                                _attachmentController.text,
                                              ),
                                        ),
                                      // tombol Upload tersedia saat proses belum selesai & bukan step 1
                                      if (!allDone && !onStep1)
                                        IconButton(
                                          icon: Icon(
                                            Icons.attach_file,
                                            size: 21.sp,
                                            color: AppColors.c0C89BF,
                                          ),
                                          onPressed: () async {
                                            final result =
                                                await FilePicker.platform
                                                    .pickFiles();
                                            if (result != null &&
                                                result.files.isNotEmpty) {
                                              final f = result.files.single;
                                              setState(() {
                                                _pickedFile =
                                                    (f.path != null)
                                                        ? File(f.path!)
                                                        : null;
                                                _attachmentController.text =
                                                    f.name;
                                              });
                                            }
                                          },
                                        ),
                                    ],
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
                        children:
                            histories.asMap().entries.map((entry) {
                              final i = entry.key;
                              final h = entry.value;
                              final done = h.tanggalWaktu != null;
                              final isActive = (!done) && (i == activeIdx);
                              final isEligible =
                                  isActive && (h.stateStatusId == '18');
                              final dateStr =
                                  h.tanggalWaktu != null
                                      ? DateFormat(
                                        'yyyy-MM-dd HH:mm',
                                      ).format(h.tanggalWaktu!)
                                      : '-';
                              return Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 32,
                                    height: 32,
                                    margin: const EdgeInsets.only(top: 14),
                                    decoration: BoxDecoration(
                                      color:
                                          done
                                              ? Colors.green
                                              : Colors.grey[400],
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      done ? Icons.check : Icons.circle,
                                      color: Colors.white,
                                      size: 18,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              "Step ${i + 1}",
                                              style: const TextStyle(
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            if (isEligible)
                                              const Padding(
                                                padding: EdgeInsets.only(
                                                  left: 6,
                                                ),
                                                child: Icon(
                                                  Icons.check_circle,
                                                  size: 16,
                                                  color: Colors.green,
                                                ),
                                              ),
                                          ],
                                        ),
                                        Text(
                                          h.statusName,
                                          style: TextStyle(
                                            color: Colors.blueGrey[700],
                                            fontSize: 13,
                                          ),
                                        ),
                                        if (i == 0)
                                          Text(
                                            d.data.nama,
                                            style: TextStyle(
                                              color: Colors.blueGrey[600],
                                              fontSize: 12,
                                              fontStyle: FontStyle.italic,
                                            ),
                                          ),
                                        if (done)
                                          Text(
                                            dateStr,
                                            style: TextStyle(
                                              color: Colors.blueGrey[500],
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
                    ),
                  ],
                ),
              ),
            ),

            // Next Step Button
            bottomNavigationBar: Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF084287),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed:
                    (activeStep != null && _isEligibleToNext(activeStep))
                        ? () async {
                          // Step 4: wajib upload file
                          if (onStep4 && _pickedFile == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'File wajib diunggah pada langkah terakhir.',
                                ),
                              ),
                            );
                            return;
                          }

                          final resp = await vm.updateHistory(
                            historyId: activeStep.id,
                            stepStatusId: vm.defaultStepStatusId ?? 12,
                            tanggalWaktu: DateTime.now(),
                            desc: _attachmentController.text,
                            file: (onStep2or3 || onStep4) ? _pickedFile : null,
                            slugToRefresh: widget.slug,
                          );

                          if (!mounted) return;

                          if (resp != null &&
                              (resp.status == 200 || resp.status == 201)) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(resp.statusMessage)),
                            );
                            setState(() {
                              _pickedFile = null;
                              _attachmentController.clear();
                            });
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(vm.error ?? 'Update failed'),
                              ),
                            );
                          }
                        }
                        : null,
                child: const Text("Next Step"),
              ),
            ),
          );
        },
      ),
    );
  }
}
