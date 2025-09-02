// lib/features/ppds/pending_assesment/presentation/view/approve_epa_assessment_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/shared/widgets/card_header.dart';
import 'package:urolog/shared/widgets/custom_app_bar.dart';

// VM
import '../view_model/log_practice_detail_view_model.dart';

class ApproveEpaAssessmentScreen extends StatelessWidget {
  final int logId;
  const ApproveEpaAssessmentScreen({super.key, required this.logId});

  String _fmtDate(DateTime? dt) {
    if (dt == null) return '-';
    String two(int v) => v.toString().padLeft(2, '0');
    return '${two(dt.day)}-${two(dt.month)}-${dt.year}';
  }

  String _fmtTime(DateTime? dt) {
    if (dt == null) return '-';
    String two(int v) => v.toString().padLeft(2, '0');
    return '${two(dt.hour)}.${two(dt.minute)}';
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      // fetch saat VM dibuat
      create: (_) => LogPracticalDetailViewModel()..fetchDetail(logId),
      child: Builder(
        builder: (context) {
          final vm = context.watch<LogPracticalDetailViewModel>();

          // ---- loading & error state ----
          if (vm.isLoading) {
            return Scaffold(
              appBar: CustomAppBar(
                title: 'Assessment',
                onBackPressed: () => Navigator.of(context).pop(),
              ),
              body: const Center(child: CircularProgressIndicator()),
            );
          }

          if (vm.error != null) {
            return Scaffold(
              appBar: CustomAppBar(
                title: 'Assessment',
                onBackPressed: () => Navigator.of(context).pop(),
              ),
              body: Center(
                child: Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Text(
                    vm.error!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              ),
            );
          }

          final d = vm.data.data; // safe-empty dari model

          final tanggal = _fmtDate(d?.tanggalWaktuLog);
          final jam = _fmtTime(d?.tanggalWaktuLog);
          final prosedur =
              (d?.tindakan?.nama ?? '').isNotEmpty
                  ? d!.tindakan!.nama!
                  : (d?.namaKegiatan ?? '-');

          final notes =
              (d?.selfReflection ?? '').trim().isEmpty
                  ? '-'
                  : d!.selfReflection!;

          final residentName = d?.mahasiswaPraktik?.mahasiswa?.nama ?? '-';
          final university =
              d?.mahasiswaPraktik?.mahasiswa?.universitasId ?? 'Universitas';

          return Scaffold(
            appBar: CustomAppBar(
              title: 'Assessment',
              onBackPressed: () => Navigator.of(context).pop(),
            ),
            body: SingleChildScrollView(
              child: SafeArea(
                child: Container(
                  color: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Column(
                    children: [
                      SizedBox(height: 5.h),

                      // Header profile
                      CardHeader(
                        profileImage: Icons.home,
                        name: residentName,
                        // TODO: ganti bila ada field dari BE
                        position: 'PPDS Urologi',
                        semester: 'Semester 4',
                        university: university,
                        notificationIcon: false,
                        notificationIconData: Icons.notifications_none,
                      ),

                      // Card detail
                      Card(
                        color: const Color(0xFFFFF6DA),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Procedure Log',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  OutlinedButton.icon(
                                    onPressed: () {
                                      nav.toDetailLogProcedureAssesment(
                                        vm.data.data?.id,
                                      );
                                    },
                                    icon: const Text(
                                      'Detail',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black,
                                      ),
                                    ),
                                    label: const Icon(
                                      Icons.arrow_forward_ios,
                                      size: 12,
                                    ),
                                    style: OutlinedButton.styleFrom(
                                      side: const BorderSide(
                                        color: Colors.black,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(24),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 0,
                                      ),
                                      backgroundColor: Colors.transparent,
                                      elevation: 0,
                                      foregroundColor: Colors.black,
                                      minimumSize: const Size(0, 30),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 6.h),

                              // Baris-baris rapi sejajar
                              _AlignedRow(label: 'Date', value: tanggal),
                              SizedBox(height: 4.h),
                              _AlignedRow(label: 'Time', value: jam),
                              SizedBox(height: 4.h),
                              _AlignedRow(label: 'Procedure', value: prosedur),
                              SizedBox(height: 4.h),
                              // Label saja (kalau nanti mau tampilkan entrustment dari rating, isi 'value'-nya)
                              const _AlignedLabel(label: 'Entrustment Level'),
                              SizedBox(height: 8.h),

                              const _AlignedLabel(label: 'Notes'),
                              SizedBox(height: 4.h),
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(10),
                                  child: Text(notes, textAlign: TextAlign.left),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 5.h),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Baris label: value dengan layout sejajar rapi:
/// - Kolom label lebar tetap [labelWidth]
/// - Teks ":" statis
/// - Kolom value Expanded (bold)
class _AlignedRow extends StatelessWidget {
  final String label;
  final String value;
  final double labelWidth;

  const _AlignedRow({
    super.key,
    required this.label,
    required this.value,
    this.labelWidth = 160,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: labelWidth.w,
          child: Text(label, style: const TextStyle(color: Colors.black87)),
        ),
        const Text(':  '),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold),
            textAlign: TextAlign.left,
            softWrap: true,
          ),
        ),
      ],
    );
  }
}

/// Label section (tanpa value) yang ikut grid label agar sejajar
class _AlignedLabel extends StatelessWidget {
  final String label;
  final double labelWidth;

  const _AlignedLabel({super.key, required this.label, this.labelWidth = 160});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: labelWidth.w,
          child: Text(label, style: const TextStyle(color: Colors.black87)),
        ),
        const Text(':  '),
      ],
    );
  }
}
