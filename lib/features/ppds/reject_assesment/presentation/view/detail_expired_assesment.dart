// lib/features/ppds/pending_assesment/presentation/view/approve_epa_assessment_feedback_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/features/ppds/pending_assesment/model/log_practice_detail_response_model.dart';
import 'package:urolog/shared/widgets/card_header.dart';
import 'package:urolog/shared/widgets/custom_app_bar.dart';

import '../../../pending_assesment/presentation/view_model/log_practice_detail_view_model.dart';

class DetailExpiredAssesment extends StatefulWidget {
  final int logId;

  const DetailExpiredAssesment({super.key, required this.logId});

  @override
  State<DetailExpiredAssesment> createState() => _DetailExpiredAssesmentState();
}

class _DetailExpiredAssesmentState extends State<DetailExpiredAssesment> {
  // ===== Helpers =====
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

  String _firstRatingNameByType(List<Rating>? ratings, String type) {
    if (ratings == null) return '-';
    final found = ratings.firstWhere(
      (r) => (r.rate?.type ?? '').toLowerCase() == type.toLowerCase(),
      orElse: () => Rating.empty(),
    );
    return (found.rate?.name ?? '').isEmpty ? '-' : (found.rate!.name!);
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      // fetch detail tepat saat VM dibuat
      create: (_) => LogPracticalDetailViewModel()..fetchDetail(widget.logId),
      child: Builder(
        builder: (context) {
          final vm = context.watch<LogPracticalDetailViewModel>();

          // ---- Loading / Error ----
          if (vm.isLoading) {
            return Scaffold(
              appBar: CustomAppBar(
                title: 'Expired Assessment',
                onBackPressed: () => Navigator.of(context).pop(),
              ),
              body: const Center(child: CircularProgressIndicator()),
            );
          }

          if (vm.error != null) {
            return Scaffold(
              appBar: CustomAppBar(
                title: 'Expired Assessment',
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

          final d = vm.data.data; // safe-empty

          // ---- Mapping field dari BE ----
          final tanggal = _fmtDate(d?.tanggalWaktuLog);
          final jam = _fmtTime(d?.tanggalWaktuLog);

          final prosedur =
              (d?.tindakan?.nama ?? '').isNotEmpty
                  ? d!.tindakan!.nama!
                  : (d?.namaKegiatan ?? '-');

          final residentName = d?.mahasiswaPraktik?.mahasiswa?.nama ?? '-';
          final university =
              d?.mahasiswaPraktik?.mahasiswa?.universitasId ?? 'Universitas';
          final konsulen = d?.konsulen?.nama ?? '-';

          // rating: difficulty/complexity + entrustment
          final complexity =
              (() {
                final d1 = _firstRatingNameByType(d?.rating, 'difficulty');
                if (d1 != '-') return d1;
                return _firstRatingNameByType(d?.rating, 'complexity');
              })();
          final entrustment = _firstRatingNameByType(d?.rating, 'entrustment');

          // notes: pakai self_reflection (kalau kosong -> '-')
          final notes =
              (d?.selfReflection ?? '').trim().isEmpty
                  ? '-'
                  : d!.selfReflection!;

          return Scaffold(
            appBar: CustomAppBar(
              title: 'Expired Assessment',
              onBackPressed: () => Navigator.of(context).pop(),
            ),
            body: SingleChildScrollView(
              child: SafeArea(
                child: Container(
                  color: Colors.white,
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Column(
                      children: [
                        SizedBox(height: 5.h),

                        // -------- Header (Resident) --------
                        CardHeader(
                          profileImage: Icons.home,
                          color: Color(0xffB0B0B0),
                          name: residentName, // dari BE
                          position:
                              'PPDS Urologi', // TODO: ganti bila ada field dari BE
                          semester:
                              'Semester 4', // TODO: ganti bila ada field dari BE
                          university: university, // dari BE
                          notificationIcon: false,
                          notificationIconData: Icons.notifications_none,
                        ),

                        // -------- Procedure Log --------
                        Card(
                          color: const Color(0xffDADADA),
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
                                        nav.toFilledEpaAssessment(d?.id ?? 0);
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
                                          borderRadius: BorderRadius.circular(
                                            24,
                                          ),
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
                                _AlignedRow(
                                  label: 'Procedure',
                                  value: prosedur,
                                ),
                                SizedBox(height: 4.h),
                                _AlignedRow(
                                  label: 'Entrustment Level',
                                  value: entrustment,
                                ),
                                SizedBox(height: 4.h),

                                _AlignedLabel(label: 'Notes'),
                                SizedBox(height: 4.h),
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(10),
                                    child: Text(
                                      notes,
                                      textAlign: TextAlign.left,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        SizedBox(height: 5.h),

                        // -------- Feedback --------
                        Card(
                          color: const Color(0XffD7EBFF),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                const Text(
                                  'Feedback',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                SizedBox(height: 6.h),

                                _AlignedRow(label: 'Date', value: tanggal),
                                SizedBox(height: 4.h),
                                _AlignedRow(label: 'Time', value: jam),
                                SizedBox(height: 4.h),
                                _AlignedRow(
                                  label: 'Assessed By',
                                  value: 'dr. $konsulen',
                                ),
                                SizedBox(height: 4.h),
                                _AlignedRow(
                                  label: 'Procedure',
                                  value: prosedur,
                                ),
                                SizedBox(height: 4.h),
                                _AlignedRow(
                                  label: 'Level of complexity',
                                  value: complexity,
                                ),
                                SizedBox(height: 4.h),
                                _AlignedRow(
                                  label: 'Entrustment Level',
                                  value: entrustment,
                                ),
                                SizedBox(height: 4.h),

                                _AlignedLabel(label: 'Notes'),
                                SizedBox(height: 4.h),
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(10),
                                    child: Text(
                                      notes,
                                      textAlign: TextAlign.left,
                                    ),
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
            ),
          );
        },
      ),
    );
  }
}

/// Baris label: value dengan layout sejajar rapi:
/// - Kolom label lebar tetap [labelWidth] (default 160)
/// - Teks ":" statis
/// - Kolom value Expanded (bold)
class _AlignedRow extends StatelessWidget {
  final String label;
  final String value;
  final double? labelWidth;

  const _AlignedRow({
    super.key,
    required this.label,
    required this.value,
    this.labelWidth,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: labelWidth?.w ?? 120.w, // default biar konsisten
            child: Text(label, style: const TextStyle(color: Colors.black87)),
          ),
          const Text(':  '),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold),
            textAlign: TextAlign.left,
            softWrap: true,
          ),
        ],
      ),
    );
  }
}

/// Label section (tanpa value) yang ikut grid label agar sejajar
class _AlignedLabel extends StatelessWidget {
  final String label;
  double? labelWidth;

  _AlignedLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: labelWidth?.w,
          child: Text(label, style: const TextStyle(color: Colors.black87)),
        ),
        const Text(':  '),
      ],
    );
  }
}
