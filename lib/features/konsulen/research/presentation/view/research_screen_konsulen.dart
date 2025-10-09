import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';
import 'package:urolog/app/constants/app_constants.dart';
import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/features/konsulen/research/presentation/model/research_response_model.dart';
import 'package:urolog/features/konsulen/research/presentation/view_model/research_konsulen_model.dart';
import 'package:urolog/features/konsulen/research/presentation/view_model/research_view_model.dart';
import 'package:urolog/gen/assets.gen.dart';
import 'package:urolog/utils/di.dart';

class ResearchScreenKonsulen extends StatefulWidget {
  const ResearchScreenKonsulen({super.key});

  @override
  State<ResearchScreenKonsulen> createState() => _ResearchScreenKonsulenState();
}

class _ResearchScreenKonsulenState extends State<ResearchScreenKonsulen> {
  final ResearchViewModelKonsulen _viewModel = ResearchViewModelKonsulen();
  int? _expandedSection;
  int? _konsulenId;

  @override
  void initState() {
    super.initState();

    // Ambil konsulenId dari local storage
    _konsulenId = appData.read(kKeyKonsulenId);

    if (_konsulenId == null) {
      log("⚠️ konsulenId NULL - kemungkinan login bukan sebagai konsulen");
    } else {
      log("✅ konsulenId berhasil ditemukan: $_konsulenId");
      // jangan auto fetch semua — kita akan fetch saat user klik tiap section
    }
  }

  final List<ActiveResearchModel> assessments = [
    ActiveResearchModel(
      title: 'Active Research',
      date: 'Last entry: -',
      status: 0,
      users: [],
    ),
    ActiveResearchModel(
      title: 'Completed Research',
      date: 'Last entry: -',
      status: 1,
      users: [],
    ),
  ];

  Color getUserCardColor(int status) {
    switch (status) {
      case 0:
        return Colors.yellow.shade200;
      case 1:
        return Colors.blue.shade200;
      default:
        return Colors.grey.shade200;
    }
  }

  String formatDate(String? rawDate) {
    if (rawDate == null || rawDate.isEmpty) return "-";
    try {
      final date = DateTime.parse(rawDate);
      return DateFormat("dd MMM yyyy").format(date);
    } catch (e) {
      return rawDate; // fallback kalau gagal parse
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Research'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: AnimatedBuilder(
        animation: _viewModel,
        builder: (context, _) {
          return SingleChildScrollView(
            child: Column(
              children:
                  assessments.map((assessment) {
                    final isExpanded = _expandedSection == assessment.status;

                    // Pilih source data & loading berdasarkan section
                    final List<ResearchDataModel> sectionData =
                        (assessment.status == 0)
                            ? _viewModel.activeItems
                            : _viewModel.completedItems;
                    final bool isLoading =
                        (assessment.status == 0)
                            ? _viewModel.loadingActive
                            : _viewModel.loadingCompleted;
                    final String? sectionError =
                        (assessment.status == 0)
                            ? _viewModel.errorActive
                            : _viewModel.errorCompleted;

                    return Column(
                      children: [
                        GestureDetector(
                          onTap: () {
                            final newExpanded =
                                isExpanded ? null : assessment.status;
                            setState(() {
                              _expandedSection = newExpanded;
                            });

                            // Jika baru di-expand dan data belum ada -> fetch
                            if (newExpanded != null && _konsulenId != null) {
                              if (newExpanded == 0 &&
                                  _viewModel.activeItems.isEmpty) {
                                _viewModel.fetchActive(_konsulenId!);
                              } else if (newExpanded == 1 &&
                                  _viewModel.completedItems.isEmpty) {
                                _viewModel.fetchCompleted(_konsulenId!);
                              }
                            }
                          },
                          child: Card(
                            color:
                                (assessment.status == 0)
                                    ? const Color(0xFFFFF1C7)
                                    : (assessment.status == 1)
                                    ? const Color(0xFFBCDDFF)
                                    : const Color(0xFFE3E5E7),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            elevation: 0,
                            child: Stack(
                              children: [
                                Positioned(
                                  left: 0,
                                  top: 0,
                                  child: SizedBox(
                                    child: Shimmer.fromColors(
                                      baseColor: Colors.white.withValues(
                                        alpha: 0.6,
                                      ),
                                      highlightColor: Colors.white,
                                      child: Opacity(
                                        opacity: 1,
                                        child: Image.asset(
                                          Assets.images.backgroundListview.path,
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(
                                    left: 16.h,
                                    right: 18.w,
                                    bottom: 12.h,
                                    top: 16.h,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            assessment.title,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(assessment.date),
                                        ],
                                      ),
                                      Icon(
                                        isExpanded
                                            ? Icons.keyboard_arrow_up
                                            : Icons.keyboard_arrow_down,
                                        size: 28,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        // CONTENT saat di-expand:
                        if (isExpanded)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6.0),
                            child: Builder(
                              builder: (_) {
                                if (isLoading) {
                                  return const Center(
                                    child: Padding(
                                      padding: EdgeInsets.all(12.0),
                                      child: CircularProgressIndicator(),
                                    ),
                                  );
                                }

                                if (sectionError != null) {
                                  return Padding(
                                    padding: const EdgeInsets.all(12.0),
                                    child: Text("Error: $sectionError"),
                                  );
                                }

                                if (sectionData.isEmpty) {
                                  return const Padding(
                                    padding: EdgeInsets.all(12.0),
                                    child: Text("No items available available"),
                                  );
                                }

                                return Column(
                                  children:
                                      sectionData.map((research) {
                                        return GestureDetector(
                                          onTap: () {
                                            nav.toResearchDetailKonsulen(
                                              status: assessment.status,
                                              researchId: research.id,
                                            );
                                          },
                                          child: Container(
                                            margin: const EdgeInsets.symmetric(
                                              horizontal: 16.0,
                                              vertical: 6,
                                            ),
                                            padding: const EdgeInsets.all(8),
                                            decoration: BoxDecoration(
                                              color: getUserCardColor(
                                                assessment.status,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              boxShadow: [
                                                BoxShadow(
                                                  blurRadius: 5,
                                                  color: Colors.grey.withValues(
                                                    alpha: 0.2,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            child: ListTile(
                                              leading: CircleAvatar(
                                                backgroundColor:
                                                    Colors.blueGrey,
                                                child: Text(
                                                  (research
                                                              .agentOfChangeName
                                                              ?.isNotEmpty ??
                                                          false)
                                                      ? research
                                                          .agentOfChangeName![0]
                                                      : "?",
                                                ),
                                              ),
                                              title: Text(
                                                research.agentOfChangeName ??
                                                    "-",
                                              ),
                                              subtitle: Text(
                                                "${research.nama}\n"
                                                "${research.konsulenNama}\n"
                                                "Inisiate Date: ${formatDate(research.inisiateDate)}",
                                              ),
                                              trailing: const Icon(
                                                Icons.chevron_right,
                                              ),
                                            ),
                                          ),
                                        );
                                      }).toList(),
                                );
                              },
                            ),
                          ),
                      ],
                    );
                  }).toList(),
            ),
          );
        },
      ),
    );
  }
}

// import 'dart:developer';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:shimmer/shimmer.dart';
// import 'package:urolog/app/constants/app_constants.dart';
// import 'package:urolog/app/router/config/route_extention.dart';
// import 'package:urolog/features/konsulen/research/presentation/model/research_response_model.dart';
// import 'package:urolog/features/konsulen/research/presentation/view_model/research_konsulen_model.dart';
// import 'package:urolog/features/konsulen/research/presentation/view_model/research_view_model.dart';
// import 'package:urolog/gen/assets.gen.dart';
// import 'package:urolog/utils/di.dart';

// class ResearchScreenKonsulen extends StatefulWidget {
//   const ResearchScreenKonsulen({super.key});

//   @override
//   State<ResearchScreenKonsulen> createState() => _ResearchScreenKonsulenState();
// }

// class _ResearchScreenKonsulenState extends State<ResearchScreenKonsulen> {
//   final ResearchViewModelKonsulen _viewModel = ResearchViewModelKonsulen();
//   int? _expandedSection;
//   int? _konsulenId;

//   @override
//   void initState() {
//     super.initState();

//     // Ambil konsulenId dari local storage
//     _konsulenId = appData.read(kKeyKonsulenId);

//     if (_konsulenId == null) {
//       log("⚠️ konsulenId NULL - kemungkinan login bukan sebagai konsulen");
//     } else {
//       log("✅ konsulenId berhasil ditemukan: $_konsulenId");
//       // jangan auto fetch semua — kita akan fetch saat user klik tiap section
//     }
//   }

//   final List<ActiveResearchModel> assessments = [
//     ActiveResearchModel(
//       title: 'Active Research',
//       date: 'Last entry: -',
//       status: 0,
//       users: [],
//     ),
//     ActiveResearchModel(
//       title: 'Completed Research',
//       date: 'Last entry: -',
//       status: 1,
//       users: [],
//     ),
//   ];

//   Color getUserCardColor(int status) {
//     switch (status) {
//       case 0:
//         return Colors.yellow.shade200;
//       case 1:
//         return Colors.blue.shade200;
//       default:
//         return Colors.grey.shade200;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Research'),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           onPressed: () => Navigator.of(context).pop(),
//         ),
//         centerTitle: true,
//         elevation: 0,
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.black,
//       ),
//       body: AnimatedBuilder(
//         animation: _viewModel,
//         builder: (context, _) {
//           return SingleChildScrollView(
//             child: Column(
//               children:
//                   assessments.map((assessment) {
//                     final isExpanded = _expandedSection == assessment.status;

//                     // Pilih source data & loading berdasarkan section
//                     final List<ResearchDataModel> sectionData =
//                         (assessment.status == 0)
//                             ? _viewModel.activeItems
//                             : _viewModel.completedItems;
//                     final bool isLoading =
//                         (assessment.status == 0)
//                             ? _viewModel.loadingActive
//                             : _viewModel.loadingCompleted;
//                     final String? sectionError =
//                         (assessment.status == 0)
//                             ? _viewModel.errorActive
//                             : _viewModel.errorCompleted;

//                     return Column(
//                       children: [
//                         GestureDetector(
//                           onTap: () {
//                             final newExpanded =
//                                 isExpanded ? null : assessment.status;
//                             setState(() {
//                               _expandedSection = newExpanded;
//                             });

//                             // Jika baru di-expand dan data belum ada -> fetch
//                             if (newExpanded != null && _konsulenId != null) {
//                               if (newExpanded == 0 &&
//                                   _viewModel.activeItems.isEmpty) {
//                                 _viewModel.fetchActive(_konsulenId!);
//                               } else if (newExpanded == 1 &&
//                                   _viewModel.completedItems.isEmpty) {
//                                 _viewModel.fetchCompleted(_konsulenId!);
//                               }
//                             }
//                           },
//                           child: Card(
//                             color:
//                                 (assessment.status == 0)
//                                     ? const Color(0xFFFFF1C7)
//                                     : (assessment.status == 1)
//                                     ? const Color(0xFFBCDDFF)
//                                     : const Color(0xFFE3E5E7),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(10.r),
//                             ),
//                             elevation: 0,
//                             child: Stack(
//                               children: [
//                                 Positioned(
//                                   left: 0,
//                                   top: 0,
//                                   child: SizedBox(
//                                     child: Shimmer.fromColors(
//                                       baseColor: Colors.white.withValues(
//                                         alpha: 0.6,
//                                       ),
//                                       highlightColor: Colors.white,
//                                       child: Opacity(
//                                         opacity: 1,
//                                         child: Image.asset(
//                                           Assets.images.backgroundListview.path,
//                                           fit: BoxFit.contain,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                                 Padding(
//                                   padding: EdgeInsets.only(
//                                     left: 16.h,
//                                     right: 18.w,
//                                     bottom: 12.h,
//                                     top: 16.h,
//                                   ),
//                                   child: Row(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       Column(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         children: [
//                                           Text(
//                                             assessment.title,
//                                             style: const TextStyle(
//                                               fontWeight: FontWeight.bold,
//                                             ),
//                                           ),
//                                           Text(assessment.date),
//                                         ],
//                                       ),
//                                       Icon(
//                                         isExpanded
//                                             ? Icons.keyboard_arrow_up
//                                             : Icons.keyboard_arrow_down,
//                                         size: 28,
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),

//                         // CONTENT saat di-expand:
//                         if (isExpanded)
//                           Padding(
//                             padding: const EdgeInsets.symmetric(vertical: 6.0),
//                             child: Builder(
//                               builder: (_) {
//                                 if (isLoading) {
//                                   return const Center(
//                                     child: Padding(
//                                       padding: EdgeInsets.all(12.0),
//                                       child: CircularProgressIndicator(),
//                                     ),
//                                   );
//                                 }

//                                 if (sectionError != null) {
//                                   return Padding(
//                                     padding: const EdgeInsets.all(12.0),
//                                     child: Text("Error: $sectionError"),
//                                   );
//                                 }

//                                 if (sectionData.isEmpty) {
//                                   return const Padding(
//                                     padding: EdgeInsets.all(12.0),
//                                     child: Text("No data available"),
//                                   );
//                                 }

//                                 return Column(
//                                   children:
//                                       sectionData.map((research) {
//                                         return GestureDetector(
//                                           onTap: () {
//                                             nav.toResearchDetailKonsulen(
//                                               status: assessment.status,
//                                               researchId: research.id,
//                                             );
//                                           },
//                                           child: Container(
//                                             margin: const EdgeInsets.symmetric(
//                                               horizontal: 16.0,
//                                               vertical: 6,
//                                             ),
//                                             padding: const EdgeInsets.all(8),
//                                             decoration: BoxDecoration(
//                                               color: getUserCardColor(
//                                                 assessment.status,
//                                               ),
//                                               borderRadius:
//                                                   BorderRadius.circular(12),
//                                               boxShadow: [
//                                                 BoxShadow(
//                                                   blurRadius: 5,
//                                                   color: Colors.grey.withValues(
//                                                     alpha: 0.2,
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                             child: ListTile(
//                                               leading: CircleAvatar(
//                                                 backgroundColor:
//                                                     Colors.blueGrey,
//                                                 child: Text(
//                                                   (research
//                                                               .agentOfChangeName
//                                                               .isNotEmpty ??
//                                                           false)
//                                                       ? research
//                                                           .agentOfChangeName[0]
//                                                       : "?",
//                                                 ),
//                                               ),
//                                               title: Text(
//                                                 research.agentOfChangeName ??
//                                                     "-",
//                                               ),
//                                               subtitle: Text(
//                                                 "${research.nama}\n${research.konsulenNama}",
//                                               ),
//                                               trailing: const Icon(
//                                                 Icons.chevron_right,
//                                               ),
//                                             ),
//                                           ),
//                                         );
//                                       }).toList(),
//                                 );
//                               },
//                             ),
//                           ),
//                       ],
//                     );
//                   }).toList(),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
