// lib/features/konsulen/epa_assessment/presentation/view/epa_procedure_log_konsulen.dart
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:urolog/app/constants/app_constants.dart';

import 'package:urolog/database/model/epa_assesment/status_log_request_model_konsulen.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view_model/status_log_view_model_konsulen.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view_model/epa_detail_view_model.dart';
import 'package:urolog/shared/widgets/custom_app_bar.dart';
import 'package:urolog/utils/di.dart';

import '../../../../../app/router/config/route_extention.dart';

// 🔽 Tambahan import untuk notifikasi & fetch detail log (ambil user_id mahasiswa)
import 'package:urolog/features/ppds/notifikasi/presentation/view_model/notifcation_view_model.dart';
import 'package:urolog/features/ppds/pending_assesment/presentation/view_model/log_practice_detail_view_model.dart';

// 🔽 Import model agar tipe PraktikDetail dikenali (berasal dari response EpaDetail)
import 'package:urolog/features/konsulen/epa_assessment/model/epa_detail_model.dart';

class EpaProcedureLogKonsulen extends StatelessWidget {
  const EpaProcedureLogKonsulen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) {
        final vm = StatusLogViewModelKonsulen();

        // API pertama: ambil list kategori
        WidgetsBinding.instance.addPostFrameCallback((_) {
          vm.fetch(
            StatusLogRequestModelKonsulen(
              filterData: true,
              keyName: "category|type",
              keyOperator: "=|=",
              keyValue: "Log Praktik|Praktik",
              orderBy: "id",
              orderType: "asc",
            ),
          );
        });

        return vm;
      },
      child: const _EpaProcedureLogBody(),
    );
  }
}

class _EpaProcedureLogBody extends StatefulWidget {
  const _EpaProcedureLogBody();

  @override
  State<_EpaProcedureLogBody> createState() => _EpaProcedureLogBodyState();
}

class _EpaProcedureLogBodyState extends State<_EpaProcedureLogBody> {
  final Map<int, EpaDetailViewModel> _detailVMs = {};
  final Set<int> _expanded = {};
  int? _konsulenId;

  // --- state untuk dialog reject
  final TextEditingController _rejectNoteCtrl = TextEditingController();
  bool _isRecReject = false;

  @override
  void initState() {
    super.initState();
    // Ambil konsulenId dari local storage (hasil login)
    _konsulenId = appData.read(kKeyKonsulenId);

    if (_konsulenId == null) {
      log("⚠️ konsulenId NULL - kemungkinan login bukan sebagai konsulen");
    } else {
      log("✅ konsulenId berhasil ditemukan: $_konsulenId");
    }
  }

  @override
  void dispose() {
    _rejectNoteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<StatusLogViewModelKonsulen>();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'EPA Procedure Log',
        onBackPressed: () => Navigator.of(context).pop(),
      ),
      body:
          vm.isLoading
              ? const Center(child: CircularProgressIndicator())
              : ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                itemCount: vm.response.data?.length ?? 0,
                itemBuilder: (context, index) {
                  final item = vm.response.data![index];
                  final title = item.name ?? '-';
                  final statusId = item.id ?? 0;

                  final isExpanded = _expanded.contains(statusId);
                  final detailVM = _detailVMs[statusId];

                  return Card(
                    color: _getCardColor(statusId),
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ExpansionTile(
                      key: Key("category_$statusId"),
                      title: Text(
                        title,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      trailing: Icon(
                        isExpanded
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_right,
                      ),
                      onExpansionChanged: (expanded) async {
                        setState(() {
                          if (expanded) {
                            _expanded.add(statusId);
                          } else {
                            _expanded.remove(statusId);
                          }
                        });

                        if (expanded && detailVM == null) {
                          final newVM = EpaDetailViewModel();
                          setState(() {
                            _detailVMs[statusId] = newVM;
                          });

                          // ✅ gunakan konsulenId dari login, bukan hardcode
                          if (_konsulenId != null) {
                            newVM.fetchDetail(_konsulenId!, statusId);
                          }
                        }
                      },
                      children: [
                        if (detailVM == null)
                          const Padding(
                            padding: EdgeInsets.all(16.0),
                            child: Center(child: CircularProgressIndicator()),
                          )
                        else
                          ChangeNotifierProvider.value(
                            value: detailVM,
                            child: Consumer<EpaDetailViewModel>(
                              builder: (context, detail, _) {
                                if (detail.isLoading) {
                                  return const Padding(
                                    padding: EdgeInsets.all(16.0),
                                    child: Center(
                                      child: CircularProgressIndicator(),
                                    ),
                                  );
                                } else if (detail.error != null) {
                                  return Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Text("Error: ${detail.error}"),
                                  );
                                } else if (detail.response.isEmpty) {
                                  return const Padding(
                                    padding: EdgeInsets.all(16.0),
                                    child: Text("No items available"),
                                  );
                                } else {
                                  return Column(
                                    children:
                                        detail.response.map((mahasiswa) {
                                          return Card(
                                            color: _getCardColor(
                                              statusId,
                                            ), // ✅ warna ikut kategori
                                            margin: const EdgeInsets.symmetric(
                                              vertical: 6,
                                              horizontal: 12,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                            ),
                                            elevation: 3,
                                            child: ExpansionTile(
                                              tilePadding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 16,
                                                    vertical: 8,
                                                  ),
                                              childrenPadding:
                                                  const EdgeInsets.only(
                                                    left: 8,
                                                    right: 8,
                                                    bottom: 12,
                                                  ),
                                              title: Row(
                                                children: [
                                                  // Foto mahasiswa
                                                  CircleAvatar(
                                                    radius: 22,
                                                    backgroundColor:
                                                        Colors.grey[200],
                                                    backgroundImage:
                                                        const NetworkImage(
                                                          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQOBBQHssj4ydxKd03FVGAeinyt4KtIa5kPSw&s",
                                                        ),
                                                  ),
                                                  const SizedBox(width: 12),
                                                  // Nama & detail
                                                  Expanded(
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          mahasiswa
                                                                  .mahasiswaNama ??
                                                              "-",
                                                          style:
                                                              const TextStyle(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                fontSize: 14,
                                                              ),
                                                        ),
                                                        Text(
                                                          "Semester ${mahasiswa.rumahSakitNama ?? '-'}",
                                                          style:
                                                              const TextStyle(
                                                                fontSize: 12,
                                                              ),
                                                        ),
                                                        Text(
                                                          mahasiswa
                                                                  .rumahSakitNama ??
                                                              "-",
                                                          style:
                                                              const TextStyle(
                                                                fontSize: 12,
                                                              ),
                                                        ),
                                                        Text(
                                                          mahasiswa
                                                                  .mahasiswaUniversitasNama ??
                                                              "-",
                                                          style:
                                                              const TextStyle(
                                                                fontSize: 12,
                                                              ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  // Notifikasi
                                                  const Icon(
                                                    Icons.notifications,
                                                    color: Colors.orange,
                                                  ),
                                                ],
                                              ),
                                              children:
                                                  mahasiswa.praktiks.map((
                                                    praktik,
                                                  ) {
                                                    return Container(
                                                      margin:
                                                          const EdgeInsets.symmetric(
                                                            vertical: 4,
                                                            horizontal: 4,
                                                          ),
                                                      decoration: BoxDecoration(
                                                        color:
                                                            Colors
                                                                .white, // ✅ level 3 putih polos
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              10,
                                                            ),
                                                        boxShadow: [
                                                          BoxShadow(
                                                            color: Colors.black
                                                                .withOpacity(
                                                                  0.05,
                                                                ),
                                                            blurRadius: 3,
                                                            offset:
                                                                const Offset(
                                                                  0,
                                                                  2,
                                                                ),
                                                          ),
                                                        ],
                                                      ),
                                                      child: ListTile(
                                                        title: Text(
                                                          praktik.namaKegiatan ??
                                                              "-",
                                                          style:
                                                              const TextStyle(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                              ),
                                                        ),
                                                        subtitle: Text(
                                                          "${praktik.namaTindakan ?? ''} (${praktik.patientName ?? '-'})",
                                                          style:
                                                              const TextStyle(
                                                                fontSize: 12,
                                                              ),
                                                        ),
                                                        trailing: () {
                                                          if (statusId == 3) {
                                                            // Pending → show both Reject + Approve
                                                            return Wrap(
                                                              spacing: 4,
                                                              children: [
                                                                // ❌ Reject
                                                                IconButton(
                                                                  onPressed: () {
                                                                    _showRejectDialog(
                                                                      praktik,
                                                                    );
                                                                  },
                                                                  icon: const Icon(
                                                                    Icons.close,
                                                                    color:
                                                                        Colors
                                                                            .red,
                                                                  ),
                                                                  tooltip:
                                                                      'Reject',
                                                                ),

                                                                // ✅ Approve
                                                                IconButton(
                                                                  onPressed: () {
                                                                    nav.toApproveAssessment(
                                                                      praktik.id ??
                                                                          0,
                                                                    );
                                                                  },
                                                                  icon: const Icon(
                                                                    Icons.check,
                                                                    color:
                                                                        Colors
                                                                            .green,
                                                                  ),
                                                                  tooltip:
                                                                      'Approve',
                                                                ),
                                                              ],
                                                            );
                                                          } else if (statusId ==
                                                              7) {
                                                            // Assessed → Approve only
                                                            return IconButton(
                                                              onPressed: () {
                                                                nav.toApproveAssessment(
                                                                  praktik.id ??
                                                                      0,
                                                                );
                                                              },
                                                              icon: const Icon(
                                                                Icons.check,
                                                                color:
                                                                    Colors
                                                                        .green,
                                                              ),
                                                              tooltip:
                                                                  'Approve',
                                                            );
                                                          } else if (statusId ==
                                                              8) {
                                                            // Rejected → Reject only
                                                            return IconButton(
                                                              onPressed: () {
                                                                _showRejectDialog(
                                                                  praktik,
                                                                );
                                                              },
                                                              icon: const Icon(
                                                                Icons.close,
                                                                color:
                                                                    Colors.red,
                                                              ),
                                                              tooltip: 'Reject',
                                                            );
                                                          }
                                                          return null; // selain itu tidak ada tombol
                                                        }(),
                                                      ),
                                                    );
                                                  }).toList(),
                                            ),
                                          );
                                        }).toList(),
                                  );
                                }
                              },
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
    );
  }

  Color _getCardColor(int statusId) {
    switch (statusId) {
      case 3: // Pending
        return const Color(0xFFFFF1C7);
      case 7: // Assessed
        return const Color(0xFFD6EAF8);
      case 8: // Rejected
        return const Color(0xFFE5E7E9);
      default:
        return Colors.white;
    }
  }

  // ===================== DIALOG REJECT =====================
  Future<void> _showRejectDialog(PraktikDetail praktik) async {
    // reset optional note setiap buka dialog
    _rejectNoteCtrl.text = '';

    final int logId = praktik.id ?? 0;

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          contentPadding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
          title: const Text('Confirmation', textAlign: TextAlign.center),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 4),
              const Text(
                'Kindly review your input before proceeding.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: Colors.black54),
              ),
              const SizedBox(height: 16),

              // Label "Feedback (Optional)"
              const Text(
                'Feedback (Optional)',
                style: TextStyle(fontSize: 12, color: Colors.black54),
              ),
              const SizedBox(height: 6),

              // TextField + ikon mic (seperti SS)
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _rejectNoteCtrl,
                      maxLines: 1,
                      decoration: InputDecoration(
                        hintText: 'Lorem Ipsum',
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Ikon mic (dummy). Sambungkan ke recorder kalau dibutuhkan.
                  InkWell(
                    onTap: () {
                      // TODO: sambungkan ke audio recorder kalau diperlukan
                      setState(() => _isRecReject = !_isRecReject);
                    },
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: const Color(0xFFEAF2FB),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        _isRecReject ? Icons.stop : Icons.mic,
                        color: const Color(0xFF084287),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          actionsAlignment: MainAxisAlignment.spaceBetween,
          actionsPadding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
          actions: [
            // Tombol Back (abu)
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              style: TextButton.styleFrom(
                foregroundColor: Colors.black87,
                backgroundColor: const Color(0xFFEAEAEA),
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: const Text('Back'),
            ),

            // Tombol Reject (biru)
            ElevatedButton(
              onPressed: () async {
                // Ambil vm dan kirim reject ke BE (logId dibawa dari parameter)
                final vm = context.read<StatusLogViewModelKonsulen>();

                try {
                  // Panggil method reject di VM
                  final note = _rejectNoteCtrl.text.trim();
                  await vm.rejectEpa(
                    logPraktikId: logId,
                    deskripsiText: note.isEmpty ? null : note,
                    deskripsiFile: null, // kalau ada file/audio, lempar di sini
                  );

                  // ✅ Ambil user_id mahasiswa dari detail log (receiver push)
                  final int? receiverUserId = await _resolveMahasiswaUserId(
                    logId,
                  );

                  // ✅ Kirim push notif kalau user id ketemu
                  if (receiverUserId != null) {
                    final notifVm =
                        context.read<NotificationPushMessageViewModel>();
                    final konsulenName =
                        (appData.read(kKeyName) as String?) ?? 'Konsulen';
                    final kegiatan = praktik.namaKegiatan ?? 'log praktik';

                    await notifVm.send(
                      userId: receiverUserId,
                      title: 'Penilaian ditolak',
                      body: '$konsulenName menolak penilaian pada "$kegiatan".',
                    );
                  }

                  if (!mounted) return;

                  // Snackbar sukses
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Assessment rejected successfully ❌'),
                      behavior: SnackBarBehavior.floating,
                      backgroundColor: Colors.redAccent,
                      duration: Duration(seconds: 2),
                    ),
                  );

                  Navigator.of(ctx).pop();

                  // Refresh list biar status terbaru tampil
                  await vm.refresh();
                } catch (e) {
                  if (!mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Gagal reject: $e'),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: const Color(0xFF084287),
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: const Text('Reject'),
            ),
          ],
        );
      },
    );
  }

  /// Ambil user_id mahasiswa dari detail log (fallback kalau tidak tersedia di list)
  Future<int?> _resolveMahasiswaUserId(int logId) async {
    try {
      final detailVm = LogPracticalDetailViewModel();
      await detailVm.fetchDetail(logId);

      final uidStr =
          detailVm.data.data?.mahasiswaPraktik?.mahasiswa?.userId?.toString();
      final uid = int.tryParse(uidStr ?? '');

      return uid; // bisa null kalau tak ketemu
    } catch (_) {
      return null;
    }
  }
}
