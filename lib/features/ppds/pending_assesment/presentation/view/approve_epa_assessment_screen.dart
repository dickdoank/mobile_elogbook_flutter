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
      // ✅ fetchDetail dipanggil saat instance VM dibuat, sehingga pasti nembak instance yang benar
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
              (d?.selfReflection ?? '-').isEmpty ? '-' : d!.selfReflection!;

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
                      CardHeader(
                        profileImage: Icons.home,
                        name: residentName, // dari BE
                        position:
                            'PPDS Urologi', // kalau ada field di BE, ganti di sini
                        semester:
                            'Semester 4', // kalau ada field di BE, ganti di sini
                        university: university, // dari BE (id/nama universitas)
                        notificationIcon: false,
                        notificationIconData: Icons.notifications_none,
                      ),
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
                                      nav.toFilledEpaAssessment();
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
                              Row(
                                children: [
                                  const Padding(
                                    padding: EdgeInsetsDirectional.only(
                                      end: 107,
                                    ),
                                    child: Text('Date'),
                                  ),
                                  Text(
                                    tanggal, // dari BE
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Padding(
                                    padding: EdgeInsetsDirectional.only(
                                      end: 104,
                                    ),
                                    child: Text('Time'),
                                  ),
                                  Text(
                                    jam, // dari BE
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Padding(
                                    padding: EdgeInsetsDirectional.only(
                                      end: 73,
                                    ),
                                    child: Text('Procedure'),
                                  ),
                                  Text(
                                    prosedur, // dari BE
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              const Row(
                                children: [
                                  Padding(
                                    padding: EdgeInsetsDirectional.only(
                                      end: 30,
                                    ),
                                    child: Text('Entrusment Level'),
                                  ),
                                  // NOTE:
                                  // Halaman ini tidak menampilkan nilai entrustment (labelnya saja).
                                  // Kalau mau, ambil dari rating BE (type == 'entrustment') seperti
                                  // implementasi di feedback screen.
                                ],
                              ),
                              const SizedBox(height: 4),
                              const Row(
                                children: [
                                  Padding(
                                    padding: EdgeInsetsDirectional.only(
                                      end: 40,
                                    ),
                                    child: Text('Notes'),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(10),
                                  child: Text(
                                    notes, // dari BE
                                    textAlign: TextAlign.left,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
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
