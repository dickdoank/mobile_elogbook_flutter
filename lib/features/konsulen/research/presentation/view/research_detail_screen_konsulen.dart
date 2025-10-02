import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/features/konsulen/research/response/research_detail_response_konsulen.dart';
import 'package:urolog/gen/colors.gen.dart';
import 'package:urolog/shared/common_widgets/custom_form_field.dart';
import 'package:file_picker/file_picker.dart';

import 'package:urolog/features/konsulen/research/presentation/view_model/research_detail_view_model_konsulen.dart';

class ResearchDetailScreenKonsulen extends StatefulWidget {
  final int status;
  final int researchId;
  const ResearchDetailScreenKonsulen({
    super.key,
    required this.status,
    required this.researchId,
  });

  @override
  State<ResearchDetailScreenKonsulen> createState() =>
      _ResearchDetailScreenKonsulenState();
}

class _ResearchDetailScreenKonsulenState
    extends State<ResearchDetailScreenKonsulen> {
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _attachmentController = TextEditingController();
  String? _selectedAttachmentType;

  late ResearchDetailViewModelKonsulen viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = ResearchDetailViewModelKonsulen();
    log(
      "Opened ResearchDetailScreenKonsulen: status=${widget.status}, id=${widget.researchId}",
    );
    viewModel.loadDetail(widget.researchId);
  }

  @override
  void dispose() {
    viewModel.dispose();
    super.dispose();
  }

  Future<void> _approveStep({
    required int historyId,
    required String date,
    required String time,
  }) async {
    final tanggalWaktu = "$date $time:00"; // format YYYY-MM-DD HH:mm:ss
    try {
      await viewModel.approveResearch(
        historyId: historyId,
        stepStatusId: 18,
        tanggalWaktu: tanggalWaktu,
        desc: "Approved from mobile",
        researchId: 0,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Step approved successfully")),
        );
      }
      viewModel.loadDetail(widget.researchId); // refresh detail
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Failed to approve: $e")));
      }
    }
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
                  Positioned(
                    left: 0,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ),
                  const Center(
                    child: Text(
                      'Research',
                      style: TextStyle(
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
      body: StreamBuilder<bool>(
        stream: viewModel.rx.isLoading,
        builder: (context, snapshot) {
          if (snapshot.data == true) {
            return const Center(child: CircularProgressIndicator());
          }
          return StreamBuilder<ResearchDetailResponseKonsulen?>(
            stream: viewModel.rx.data,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Center(child: Text("Error: ${snapshot.error}"));
              }
              if (!snapshot.hasData) {
                return const Center(child: Text("No items available"));
              }

              final datum = snapshot.data!;
              _dateController.text = datum.inisiateDate ?? "";

              return SafeArea(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // ======== HEADER CARD ========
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
                                children: [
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
                                  Text(
                                    "Research Title",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14.sp,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  CustomFormField(
                                    borderRadius: 10.sp,
                                    borderCOlor: AppColors.textInputBorder,
                                    fillColor: AppColors.textInputFill,
                                    isRead: true,
                                    hintText: datum.nama,
                                  ),
                                  SizedBox(height: 16.h),
                                  Text(
                                    "Supervisor",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14.sp,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  CustomFormField(
                                    borderRadius: 10.sp,
                                    borderCOlor: AppColors.textInputBorder,
                                    fillColor: AppColors.textInputFill,
                                    isRead: true,
                                    hintText: datum.konsulenNama ?? "-",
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
                                    borderRadius: 10.sp,
                                    borderCOlor: AppColors.textInputBorder,
                                    fillColor: AppColors.textInputFill,
                                    isRead: true,
                                    hintText: datum.fileLink ?? "-",
                                    controller: _attachmentController,
                                    suffixIcon: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        // IconButton(
                                        //   icon: Icon(
                                        //     Icons.attach_file,
                                        //     size: 21.sp,
                                        //     color: AppColors.c0C89BF,
                                        //   ),
                                        //   onPressed: () async {

                                        //     // FilePickerResult? result =
                                        //     //     await FilePicker.platform
                                        //     //         .pickFiles();
                                        //     // if (result != null &&
                                        //     //     result.files.isNotEmpty) {
                                        //     //   setState(() {
                                        //     //     _selectedAttachmentType =
                                        //     //         'file';
                                        //     //     _attachmentController.text =
                                        //     //         result.files.single.name;
                                        //     //   });
                                        //     // }
                                        //   },
                                        // ),
                                        IconButton(
                                          icon: Icon(
                                            Icons.link,
                                            size: 21.sp,
                                            color: AppColors.c0C89BF,
                                          ),
                                          onPressed: () async {
                                            final url = datum.fileLink;
                                            if (url != null &&
                                                url.trim().isNotEmpty) {
                                              final uri = Uri.parse(url);
                                              if (await canLaunchUrl(uri)) {
                                                await launchUrl(
                                                  uri,
                                                  mode:
                                                      LaunchMode
                                                          .externalApplication,
                                                );
                                              } else {
                                                ScaffoldMessenger.of(
                                                  context,
                                                ).showSnackBar(
                                                  SnackBar(
                                                    content: Text(
                                                      "Tidak bisa membuka link: $url",
                                                    ),
                                                  ),
                                                );
                                              }
                                            } else {
                                              ScaffoldMessenger.of(
                                                context,
                                              ).showSnackBar(
                                                const SnackBar(
                                                  content: Text(
                                                    "Link tidak tersedia",
                                                  ),
                                                ),
                                              );
                                            }
                                            // final urlController =
                                            //     TextEditingController();
                                            // String?
                                            // url = await showDialog<String>(
                                            //   context: context,
                                            //   builder: (context) {
                                            //     return AlertDialog(
                                            //       title: const Text(
                                            //         'Enter URL',
                                            //       ),
                                            //       content: TextField(
                                            //         controller: urlController,
                                            //         decoration:
                                            //             const InputDecoration(
                                            //               hintText:
                                            //                   'Paste or type URL',
                                            //             ),
                                            //       ),
                                            //       actions: [
                                            //         TextButton(
                                            //           onPressed:
                                            //               () =>
                                            //                   Navigator.of(
                                            //                     context,
                                            //                   ).pop(),
                                            //           child: const Text(
                                            //             'Cancel',
                                            //           ),
                                            //         ),
                                            //         ElevatedButton(
                                            //           onPressed:
                                            //               () => Navigator.of(
                                            //                 context,
                                            //               ).pop(
                                            //                 urlController.text,
                                            //               ),
                                            //           child: const Text(
                                            //             'Attach',
                                            //           ),
                                            //         ),
                                            //       ],
                                            //     );
                                            //   },
                                            // );
                                            // if (url != null &&
                                            //     url.trim().isNotEmpty) {
                                            //   setState(() {
                                            //     _selectedAttachmentType = 'url';
                                            //     _attachmentController.text =
                                            //         url.trim();
                                            //   });
                                            // }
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
                      // ======== HISTORY LIST ========
                      Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          children:
                              datum.history.map((h) {
                                String dateStr = h.tanggalWaktu ?? '';
                                String datePart =
                                    dateStr.contains(' ')
                                        ? dateStr.split(' ')[0]
                                        : dateStr;

                                Color cardColor;
                                if (h.stateStatusId == "17") {
                                  cardColor = Colors.yellow[700]!;
                                } else if (h.stateStatusId == "18") {
                                  cardColor = AppColors.mainBlueColor;
                                } else {
                                  cardColor = Colors.grey[200]!;
                                }

                                return GestureDetector(
                                  onTap: () async {
                                    if (h.stateStatusId == "17") {
                                      final dateController =
                                          TextEditingController(
                                            text: DateFormat(
                                              "yyyy-MM-dd",
                                            ).format(DateTime.now()),
                                          );
                                      final timeController =
                                          TextEditingController(
                                            text: DateFormat(
                                              "HH:mm",
                                            ).format(DateTime.now()),
                                          );

                                      final confirmed = await showDialog<bool>(
                                        context: context,
                                        barrierDismissible: false,
                                        builder: (context) {
                                          return AlertDialog(
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                            ),
                                            contentPadding:
                                                const EdgeInsets.all(16),
                                            content: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.stretch,
                                              children: [
                                                const Text(
                                                  "Date",
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 14,
                                                  ),
                                                ),
                                                const SizedBox(height: 6),
                                                TextField(
                                                  controller: dateController,
                                                  readOnly: true,
                                                  decoration: InputDecoration(
                                                    filled: true,
                                                    fillColor: const Color(
                                                      0xFFF5F9FF,
                                                    ),
                                                    suffixIcon: const Icon(
                                                      Icons.calendar_today,
                                                    ),
                                                    border: OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            10,
                                                          ),
                                                    ),
                                                  ),
                                                  onTap: () async {
                                                    final picked =
                                                        await showDatePicker(
                                                          context: context,
                                                          initialDate:
                                                              DateTime.now(),
                                                          firstDate: DateTime(
                                                            2000,
                                                          ),
                                                          lastDate: DateTime(
                                                            2100,
                                                          ),
                                                        );
                                                    if (picked != null) {
                                                      dateController
                                                          .text = DateFormat(
                                                        "yyyy-MM-dd",
                                                      ).format(picked);
                                                    }
                                                  },
                                                ),
                                                const SizedBox(height: 16),
                                                const Text(
                                                  "Time",
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 14,
                                                  ),
                                                ),
                                                const SizedBox(height: 6),
                                                TextField(
                                                  controller: timeController,
                                                  readOnly: true,
                                                  decoration: InputDecoration(
                                                    filled: true,
                                                    fillColor: const Color(
                                                      0xFFF5F9FF,
                                                    ),
                                                    suffixIcon: const Icon(
                                                      Icons.access_time,
                                                    ),
                                                    border: OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            10,
                                                          ),
                                                    ),
                                                  ),
                                                  onTap: () async {
                                                    final picked =
                                                        await showTimePicker(
                                                          context: context,
                                                          initialTime:
                                                              TimeOfDay.now(),
                                                        );
                                                    if (picked != null) {
                                                      timeController.text =
                                                          "${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}";
                                                    }
                                                  },
                                                ),
                                                const SizedBox(height: 24),
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child: ElevatedButton(
                                                        style: ElevatedButton.styleFrom(
                                                          backgroundColor:
                                                              Colors.grey[400],
                                                          shape: RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  8,
                                                                ),
                                                          ),
                                                        ),
                                                        onPressed:
                                                            () => Navigator.of(
                                                              context,
                                                            ).pop(false),
                                                        child: const Text(
                                                          "Cancel",
                                                        ),
                                                      ),
                                                    ),
                                                    const SizedBox(width: 12),
                                                    Expanded(
                                                      child: ElevatedButton(
                                                        style: ElevatedButton.styleFrom(
                                                          backgroundColor:
                                                              const Color(
                                                                0xFF084287,
                                                              ),
                                                          shape: RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  8,
                                                                ),
                                                          ),
                                                        ),
                                                        onPressed: () {
                                                          Navigator.of(
                                                            context,
                                                          ).pop(true);
                                                        },
                                                        child: const Text(
                                                          "Approve",
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      );

                                      if (confirmed == true) {
                                        await _approveStep(
                                          historyId: h.id,
                                          date: dateController.text,
                                          time: timeController.text,
                                        );
                                      }
                                    }
                                  },
                                  child: Card(
                                    elevation: 0,
                                    color: cardColor,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    margin: const EdgeInsets.only(bottom: 12),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 16,
                                        horizontal: 16,
                                      ),
                                      child: Row(
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              if (h.stateStatusId == "18")
                                                Text(
                                                  datePart,
                                                  style: const TextStyle(
                                                    fontSize: 10,
                                                    color: Colors.black87,
                                                  ),
                                                ),
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                  top: 4.0,
                                                ),
                                                child: Text(
                                                  h.statusName,
                                                  style: const TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 12,
                                                    color: Colors.black87,
                                                  ),
                                                ),
                                              ),
                                              if (h.stateStatusId == "18")
                                                Text(
                                                  datum.konsulenNama ?? "",
                                                  style: const TextStyle(
                                                    fontSize: 10,
                                                    color: Colors.black87,
                                                  ),
                                                ),
                                            ],
                                          ),
                                          const Spacer(),
                                          if (h.stateStatusId == "18")
                                            Icon(
                                              Icons.check_circle,
                                              color: Colors.green[700],
                                              size: 28,
                                            ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      bottomNavigationBar: StreamBuilder<ResearchDetailResponseKonsulen?>(
        stream: viewModel.rx.data,
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const SizedBox();
          final datum = snapshot.data!;
          final allCompleted = datum.history.every(
            (h) => h.stateStatusId == "18",
          );
          if (!allCompleted) return const SizedBox();
          return Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 16.0,
            ),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF084287),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () => nav.toHome(),
              child: const Text('All Steps Completed'),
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
// import 'package:intl/intl.dart';
// import 'package:urolog/app/router/config/route_extention.dart';
// import 'package:urolog/features/konsulen/research/response/research_detail_response_konsulen.dart';
// import 'package:urolog/gen/colors.gen.dart';
// import 'package:urolog/shared/common_widgets/custom_form_field.dart';
// import 'package:file_picker/file_picker.dart';

// import 'package:urolog/features/konsulen/research/presentation/view_model/research_detail_view_model_konsulen.dart';

// class ResearchDetailScreenKonsulen extends StatefulWidget {
//   final int status;
//   final int researchId;
//   const ResearchDetailScreenKonsulen({
//     super.key,
//     required this.status,
//     required this.researchId,
//   });

//   @override
//   State<ResearchDetailScreenKonsulen> createState() =>
//       _ResearchDetailScreenKonsulenState();
// }

// class _ResearchDetailScreenKonsulenState
//     extends State<ResearchDetailScreenKonsulen> {
//   final TextEditingController _dateController = TextEditingController();
//   final TextEditingController _attachmentController = TextEditingController();
//   String? _selectedAttachmentType;

//   late ResearchDetailViewModelKonsulen viewModel;

//   @override
//   void initState() {
//     super.initState();
//     viewModel = ResearchDetailViewModelKonsulen();
//     log(
//       "Opened ResearchDetailScreenKonsulen: status=${widget.status}, id=${widget.researchId}",
//     );
//     viewModel.loadDetail(widget.researchId);
//   }

//   @override
//   void dispose() {
//     viewModel.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: PreferredSize(
//         preferredSize: const Size.fromHeight(56),
//         child: Container(
//           decoration: const BoxDecoration(color: Color(0xFF084287)),
//           child: SafeArea(
//             child: SizedBox(
//               height: 56,
//               child: Stack(
//                 alignment: Alignment.center,
//                 children: [
//                   Positioned(
//                     left: 0,
//                     child: IconButton(
//                       icon: const Icon(Icons.arrow_back, color: Colors.white),
//                       onPressed: () {
//                         Navigator.of(context).pop();
//                       },
//                     ),
//                   ),
//                   const Center(
//                     child: Text(
//                       'Research',
//                       style: TextStyle(
//                         fontSize: 20,
//                         color: Colors.white,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//       body: StreamBuilder<bool>(
//         stream: viewModel.rx.isLoading,
//         builder: (context, snapshot) {
//           if (snapshot.data == true) {
//             return const Center(child: CircularProgressIndicator());
//           }
//           return StreamBuilder<ResearchDetailResponseKonsulen?>(
//             stream: viewModel.rx.data,
//             builder: (context, snapshot) {
//               if (snapshot.hasError) {
//                 return Center(child: Text("Error: ${snapshot.error}"));
//               }
//               if (!snapshot.hasData) {
//                 return const Center(child: Text("No items available"));
//               }

//               final datum = snapshot.data!;
//               _dateController.text = datum.inisiateDate ?? "";

//               return SafeArea(
//                 child: SingleChildScrollView(
//                   child: Column(
//                     children: [
//                       // ======== HEADER CARD ========
//                       Container(
//                         decoration: const BoxDecoration(
//                           color: Color(0xFF084287),
//                           borderRadius: BorderRadius.only(
//                             bottomLeft: Radius.circular(30),
//                             bottomRight: Radius.circular(30),
//                           ),
//                         ),
//                         child: Padding(
//                           padding: const EdgeInsets.only(
//                             left: 20,
//                             bottom: 20,
//                             right: 20,
//                           ),
//                           child: Card(
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(20),
//                             ),
//                             child: Padding(
//                               padding: const EdgeInsets.all(24.0),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     "Select Date",
//                                     style: TextStyle(
//                                       fontWeight: FontWeight.bold,
//                                       fontSize: 14.sp,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 4),
//                                   CustomFormField(
//                                     isRead: true,
//                                     borderCOlor: AppColors.textInputBorder,
//                                     fillColor: AppColors.textInputFill,
//                                     borderRadius: 10.sp,
//                                     controller: _dateController,
//                                     suffixIcon: Icon(
//                                       Icons.calendar_today,
//                                       size: 21.sp,
//                                       color: AppColors.c0C89BF,
//                                     ),
//                                   ),
//                                   SizedBox(height: 16.h),
//                                   Text(
//                                     "Research Title",
//                                     style: TextStyle(
//                                       fontWeight: FontWeight.bold,
//                                       fontSize: 14.sp,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 4),
//                                   CustomFormField(
//                                     borderRadius: 10.sp,
//                                     borderCOlor: AppColors.textInputBorder,
//                                     fillColor: AppColors.textInputFill,
//                                     isRead: true,
//                                     hintText: datum.nama,
//                                   ),
//                                   SizedBox(height: 16.h),
//                                   Text(
//                                     "Supervisor",
//                                     style: TextStyle(
//                                       fontWeight: FontWeight.bold,
//                                       fontSize: 14.sp,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 4),
//                                   CustomFormField(
//                                     borderRadius: 10.sp,
//                                     borderCOlor: AppColors.textInputBorder,
//                                     fillColor: AppColors.textInputFill,
//                                     isRead: true,
//                                     hintText: datum.konsulenNama ?? "-",
//                                   ),
//                                   SizedBox(height: 16.h),
//                                   Text(
//                                     "Attachments",
//                                     style: TextStyle(
//                                       fontWeight: FontWeight.bold,
//                                       fontSize: 14.sp,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 4),
//                                   CustomFormField(
//                                     borderRadius: 10.sp,
//                                     borderCOlor: AppColors.textInputBorder,
//                                     fillColor: AppColors.textInputFill,
//                                     isRead: true,
//                                     controller: _attachmentController,
//                                     suffixIcon: Row(
//                                       mainAxisSize: MainAxisSize.min,
//                                       children: [
//                                         IconButton(
//                                           icon: Icon(
//                                             Icons.attach_file,
//                                             size: 21.sp,
//                                             color: AppColors.c0C89BF,
//                                           ),
//                                           onPressed: () async {
//                                             FilePickerResult? result =
//                                                 await FilePicker.platform
//                                                     .pickFiles();
//                                             if (result != null &&
//                                                 result.files.isNotEmpty) {
//                                               setState(() {
//                                                 _selectedAttachmentType =
//                                                     'file';
//                                                 _attachmentController.text =
//                                                     result.files.single.name;
//                                               });
//                                             }
//                                           },
//                                         ),
//                                         IconButton(
//                                           icon: Icon(
//                                             Icons.link,
//                                             size: 21.sp,
//                                             color: AppColors.c0C89BF,
//                                           ),
//                                           onPressed: () async {
//                                             final urlController =
//                                                 TextEditingController();
//                                             String?
//                                             url = await showDialog<String>(
//                                               context: context,
//                                               builder: (context) {
//                                                 return AlertDialog(
//                                                   title: const Text(
//                                                     'Enter URL',
//                                                   ),
//                                                   content: TextField(
//                                                     controller: urlController,
//                                                     decoration:
//                                                         const InputDecoration(
//                                                           hintText:
//                                                               'Paste or type URL',
//                                                         ),
//                                                   ),
//                                                   actions: [
//                                                     TextButton(
//                                                       onPressed:
//                                                           () =>
//                                                               Navigator.of(
//                                                                 context,
//                                                               ).pop(),
//                                                       child: const Text(
//                                                         'Cancel',
//                                                       ),
//                                                     ),
//                                                     ElevatedButton(
//                                                       onPressed:
//                                                           () => Navigator.of(
//                                                             context,
//                                                           ).pop(
//                                                             urlController.text,
//                                                           ),
//                                                       child: const Text(
//                                                         'Attach',
//                                                       ),
//                                                     ),
//                                                   ],
//                                                 );
//                                               },
//                                             );
//                                             if (url != null &&
//                                                 url.trim().isNotEmpty) {
//                                               setState(() {
//                                                 _selectedAttachmentType = 'url';
//                                                 _attachmentController.text =
//                                                     url.trim();
//                                               });
//                                             }
//                                           },
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                       // ======== HISTORY LIST ========
//                       Padding(
//                         padding: const EdgeInsets.all(24.0),
//                         child: Column(
//                           children:
//                               datum.history.map((h) {
//                                 String dateStr = h.tanggalWaktu ?? '';
//                                 String datePart = '';
//                                 if (dateStr.contains(' ')) {
//                                   datePart = dateStr.split(' ')[0];
//                                 } else {
//                                   datePart = dateStr;
//                                 }
//                                 Color cardColor;
//                                 if (h.stateStatusId == "17") {
//                                   cardColor = Colors.yellow[700]!;
//                                 } else if (h.stateStatusId == "18") {
//                                   cardColor = AppColors.mainBlueColor;
//                                 } else {
//                                   cardColor = Colors.grey[200]!;
//                                 }

//                                 return GestureDetector(
//                                   onTap: () async {
//                                     if (h.stateStatusId == "17") {
//                                       final dateController =
//                                           TextEditingController(
//                                             text: DateFormat(
//                                               "dd-MM-yyyy",
//                                             ).format(DateTime.now()),
//                                           );
//                                       final timeController =
//                                           TextEditingController(
//                                             text: DateFormat(
//                                               "HH:mm",
//                                             ).format(DateTime.now()),
//                                           );

//                                       final confirmed = await showDialog<bool>(
//                                         context: context,
//                                         barrierDismissible: false,
//                                         builder: (context) {
//                                           return AlertDialog(
//                                             shape: RoundedRectangleBorder(
//                                               borderRadius:
//                                                   BorderRadius.circular(16),
//                                             ),
//                                             contentPadding:
//                                                 const EdgeInsets.all(16),
//                                             content: Column(
//                                               mainAxisSize: MainAxisSize.min,
//                                               crossAxisAlignment:
//                                                   CrossAxisAlignment.stretch,
//                                               children: [
//                                                 const Text(
//                                                   "Date",
//                                                   style: TextStyle(
//                                                     fontWeight: FontWeight.bold,
//                                                     fontSize: 14,
//                                                   ),
//                                                 ),
//                                                 const SizedBox(height: 6),
//                                                 TextField(
//                                                   controller: dateController,
//                                                   readOnly: true,
//                                                   decoration: InputDecoration(
//                                                     filled: true,
//                                                     fillColor: const Color(
//                                                       0xFFF5F9FF,
//                                                     ),
//                                                     suffixIcon: const Icon(
//                                                       Icons.calendar_today,
//                                                     ),
//                                                     border: OutlineInputBorder(
//                                                       borderRadius:
//                                                           BorderRadius.circular(
//                                                             10,
//                                                           ),
//                                                     ),
//                                                   ),
//                                                   onTap: () async {
//                                                     final picked =
//                                                         await showDatePicker(
//                                                           context: context,
//                                                           initialDate:
//                                                               DateTime.now(),
//                                                           firstDate: DateTime(
//                                                             2000,
//                                                           ),
//                                                           lastDate: DateTime(
//                                                             2100,
//                                                           ),
//                                                         );
//                                                     if (picked != null) {
//                                                       dateController
//                                                           .text = DateFormat(
//                                                         "dd-MM-yyyy",
//                                                       ).format(picked);
//                                                     }
//                                                   },
//                                                 ),
//                                                 const SizedBox(height: 16),
//                                                 const Text(
//                                                   "Time",
//                                                   style: TextStyle(
//                                                     fontWeight: FontWeight.bold,
//                                                     fontSize: 14,
//                                                   ),
//                                                 ),
//                                                 const SizedBox(height: 6),
//                                                 TextField(
//                                                   controller: timeController,
//                                                   readOnly: true,
//                                                   decoration: InputDecoration(
//                                                     filled: true,
//                                                     fillColor: const Color(
//                                                       0xFFF5F9FF,
//                                                     ),
//                                                     suffixIcon: const Icon(
//                                                       Icons.access_time,
//                                                     ),
//                                                     border: OutlineInputBorder(
//                                                       borderRadius:
//                                                           BorderRadius.circular(
//                                                             10,
//                                                           ),
//                                                     ),
//                                                   ),
//                                                   onTap: () async {
//                                                     final picked =
//                                                         await showTimePicker(
//                                                           context: context,
//                                                           initialTime:
//                                                               TimeOfDay.now(),
//                                                         );
//                                                     if (picked != null) {
//                                                       timeController.text =
//                                                           "${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}";
//                                                     }
//                                                   },
//                                                 ),
//                                                 const SizedBox(height: 24),
//                                                 Row(
//                                                   children: [
//                                                     Expanded(
//                                                       child: ElevatedButton(
//                                                         style: ElevatedButton.styleFrom(
//                                                           backgroundColor:
//                                                               Colors.grey[400],
//                                                           shape: RoundedRectangleBorder(
//                                                             borderRadius:
//                                                                 BorderRadius.circular(
//                                                                   8,
//                                                                 ),
//                                                           ),
//                                                         ),
//                                                         onPressed:
//                                                             () => Navigator.of(
//                                                               context,
//                                                             ).pop(false),
//                                                         child: const Text(
//                                                           "Cancel",
//                                                         ),
//                                                       ),
//                                                     ),
//                                                     const SizedBox(width: 12),
//                                                     Expanded(
//                                                       child: ElevatedButton(
//                                                         style: ElevatedButton.styleFrom(
//                                                           backgroundColor:
//                                                               const Color(
//                                                                 0xFF084287,
//                                                               ),
//                                                           shape: RoundedRectangleBorder(
//                                                             borderRadius:
//                                                                 BorderRadius.circular(
//                                                                   8,
//                                                                 ),
//                                                           ),
//                                                         ),
//                                                         onPressed: () {
//                                                           // TODO: API call
//                                                           Navigator.of(
//                                                             context,
//                                                           ).pop(true);
//                                                         },
//                                                         child: const Text(
//                                                           "Approve",
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   ],
//                                                 ),
//                                               ],
//                                             ),
//                                           );
//                                         },
//                                       );

//                                       if (confirmed == true) {
//                                         // TODO: panggil API update status
//                                         // date = dateController.text
//                                         // time = timeController.text
//                                       }
//                                     }
//                                   },
//                                   child: Card(
//                                     elevation: 0,
//                                     color: cardColor,
//                                     shape: RoundedRectangleBorder(
//                                       borderRadius: BorderRadius.circular(16),
//                                     ),
//                                     margin: const EdgeInsets.only(bottom: 12),
//                                     child: Padding(
//                                       padding: const EdgeInsets.symmetric(
//                                         vertical: 16,
//                                         horizontal: 16,
//                                       ),
//                                       child: Row(
//                                         children: [
//                                           Column(
//                                             crossAxisAlignment:
//                                                 CrossAxisAlignment.start,
//                                             children: [
//                                               if (h.stateStatusId == "18")
//                                                 Text(
//                                                   datePart,
//                                                   style: const TextStyle(
//                                                     fontSize: 10,
//                                                     color: Colors.black87,
//                                                   ),
//                                                 ),
//                                               Padding(
//                                                 padding: const EdgeInsets.only(
//                                                   top: 4.0,
//                                                 ),
//                                                 child: Text(
//                                                   h.statusName,
//                                                   style: const TextStyle(
//                                                     fontWeight: FontWeight.bold,
//                                                     fontSize: 12,
//                                                     color: Colors.black87,
//                                                   ),
//                                                 ),
//                                               ),
//                                               if (h.stateStatusId == "18")
//                                                 Text(
//                                                   datum.konsulenNama ?? "",
//                                                   style: const TextStyle(
//                                                     fontSize: 10,
//                                                     color: Colors.black87,
//                                                   ),
//                                                 ),
//                                             ],
//                                           ),
//                                           const Spacer(),
//                                           if (h.stateStatusId == "18")
//                                             Icon(
//                                               Icons.check_circle,
//                                               color: Colors.green[700],
//                                               size: 28,
//                                             ),
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                 );
//                               }).toList(),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//       bottomNavigationBar: StreamBuilder<ResearchDetailResponseKonsulen?>(
//         stream: viewModel.rx.data,
//         builder: (context, snapshot) {
//           if (!snapshot.hasData) return const SizedBox();
//           final datum = snapshot.data!;
//           final allCompleted = datum.history.every(
//             (h) => h.stateStatusId == "18",
//           );
//           if (!allCompleted) return const SizedBox();
//           return Container(
//             padding: const EdgeInsets.symmetric(
//               horizontal: 24.0,
//               vertical: 16.0,
//             ),
//             child: ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: const Color(0xFF084287),
//                 foregroundColor: Colors.white,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//               ),
//               onPressed: () {
//                 nav.toHome();
//               },
//               child: const Text('All Steps Completed'),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
