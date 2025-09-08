import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:urolog/app/constants/app_constants.dart';

import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/database/model/epa_assesment/status_log_request_model_konsulen.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view_model/status_log_view_model_konsulen.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view_model/epa_detail_view_model.dart';
import 'package:urolog/shared/widgets/custom_app_bar.dart';
import 'package:urolog/utils/di.dart';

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
                                    child: Text("Tidak ada data"),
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
                                                        trailing: Text(
                                                          "Nilai: ${praktik.nilai ?? '-'}",
                                                          style:
                                                              const TextStyle(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                fontSize: 12,
                                                              ),
                                                        ),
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
}

// class _EpaProcedureLogBody extends StatefulWidget {
//   const _EpaProcedureLogBody();

//   @override
//   State<_EpaProcedureLogBody> createState() => _EpaProcedureLogBodyState();
// }

// class _EpaProcedureLogBodyState extends State<_EpaProcedureLogBody> {
//   final Map<int, EpaDetailViewModel> _detailVMs = {};
//   final Set<int> _expanded = {};

//   @override
//   Widget build(BuildContext context) {
//     final vm = context.watch<StatusLogViewModelKonsulen>();

//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: CustomAppBar(
//         title: 'EPA Procedure Log',
//         onBackPressed: () => Navigator.of(context).pop(),
//       ),
//       body: vm.isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : ListView.builder(
//               padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
//               itemCount: vm.response.data?.length ?? 0,
//               itemBuilder: (context, index) {
//                 final item = vm.response.data![index];
//                 final title = item.name ?? '-';
//                 final statusId = item.id ?? 0; // contoh: 6=pending,7=assessed,8=rejected

//                 final isExpanded = _expanded.contains(statusId);
//                 final detailVM = _detailVMs[statusId];

//                 return Card(
//                   color: _getCardColor(statusId),
//                   margin: const EdgeInsets.symmetric(vertical: 8),
//                   child: ExpansionTile(
//                     key: Key("category_$statusId"),
//                     title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
//                     trailing: Icon(
//                       isExpanded
//                           ? Icons.keyboard_arrow_up
//                           : Icons.keyboard_arrow_right,
//                     ),
//                     onExpansionChanged: (expanded) async {
//                       setState(() {
//                         if (expanded) {
//                           _expanded.add(statusId);
//                         } else {
//                           _expanded.remove(statusId);
//                         }
//                       });

//                       if (expanded && detailVM == null) {
//                         final newVM = EpaDetailViewModel();
//                         setState(() {
//                           _detailVMs[statusId] = newVM;
//                         });
//                         await newVM.fetchDetail(6, statusId); // konsulenId=6 contoh hardcode
//                       }
//                     },
//                     children: [
//                       if (detailVM == null || detailVM.isLoading)
//                         const Padding(
//                           padding: EdgeInsets.all(16.0),
//                           child: Center(child: CircularProgressIndicator()),
//                         )
//                       else if (detailVM.error != null)
//                         Padding(
//                           padding: const EdgeInsets.all(16.0),
//                           child: Text("Error: ${detailVM.error}"),
//                         )
//                       else
//                         Column(
//                           children: detailVM.response.map((mahasiswa) {
//                             return Card(
//                               margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                               elevation: 2,
//                               child: ExpansionTile(
//                                 title: Text(
//                                   "${mahasiswa.mahasiswaNama} (${mahasiswa.mahasiswaUniversitasNama})",
//                                   style: const TextStyle(
//                                     fontWeight: FontWeight.bold,
//                                     fontSize: 14,
//                                   ),
//                                 ),
//                                 subtitle: Text(mahasiswa.rumahSakitNama ?? "-"),
//                                 children: mahasiswa.praktiks.map((praktik) {
//                                   return ListTile(
//                                     title: Text(praktik.namaKegiatan ?? "-"),
//                                     subtitle: Text(
//                                       "${praktik.namaTindakan ?? ''} (${praktik.patientName ?? '-'})",
//                                     ),
//                                     trailing: Text("Nilai: ${praktik.nilai ?? '-'}"),
//                                   );
//                                 }).toList(),
//                               ),
//                             );
//                           }).toList(),
//                         ),
//                     ],
//                   ),
//                 );
//               },
//             ),
//     );
//   }
// }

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
