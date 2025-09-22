// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:urolog/features/konsulen/mini_cex/model/expand_satu/mini_cex_expand_satu_response_model.dart';
// import 'package:urolog/features/konsulen/mini_cex/view_model/minicex_detail_konsulen_view_model.dart';
// import 'package:urolog/features/konsulen/mini_cex/model/detail_mini_cex/minicex_detail_konsulen_response_model.dart';

// class DetailMiniCekAssessmentScreen extends StatelessWidget {
//   final String ujianId;
//   final UjianData ujian;
//   final String statusCard;
//   final String slugID;

//   const DetailMiniCekAssessmentScreen({
//     super.key,
//     required this.ujianId,
//     required this.ujian,
//     required this.statusCard,
//     required this.slugID,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(
//       create:
//           (_) => MiniCexDetailKonsulenViewModel()..fetchMiniCexDetail(slugID),
//       child: Scaffold(
//         appBar: AppBar(title: const Text("Detail Mini-CEX Assessment")),
//         body: Consumer<MiniCexDetailKonsulenViewModel>(
//           builder: (context, vm, _) {
//             if (vm.isLoading) {
//               return const Center(child: CircularProgressIndicator());
//             }

//             if (vm.error != null) {
//               return Center(child: Text("Error: ${vm.error}"));
//             }

//             if (vm.detail == null || vm.detail!.data == null) {
//               return const Center(child: Text("No data available"));
//             }

//             final detail = vm.detail!.data!;

//             return SingleChildScrollView(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   _buildInfoCard(detail),
//                   const SizedBox(height: 16),
//                   _buildPenilaianList(detail),
//                 ],
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }

//   /// Card Informasi Utama
//   Widget _buildInfoCard(MiniCexDetailData detail) {
//     return Card(
//       elevation: 2,
//       margin: EdgeInsets.zero,
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               "Nama Ujian: ${detail.namaUjian ?? '-'}",
//               style: const TextStyle(fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 8),
//             Text("Mahasiswa: ${detail.namaMahasiswa ?? '-'}"),
//             Text("Universitas: ${detail.mahasiswaUniv ?? '-'}"),
//             Text("Divisi: ${detail.namaDivisi ?? '-'}"),
//             Text("Fokus: ${detail.namaFocus ?? '-'}"),
//             const SizedBox(height: 8),
//             Text("Tanggal Diajukan: ${detail.tanggalWaktuDiajukan ?? '-'}"),
//             Text("Tanggal Disetujui: ${detail.tanggalWaktuDisetujui ?? '-'}"),
//             Text(
//               "Estimasi Pelaksanaan: ${detail.estimateTanggalDilakukan ?? '-'}",
//             ),
//             Text("Feedback: ${detail.desc ?? '-'}"),
//           ],
//         ),
//       ),
//     );
//   }

//   /// List Penilaian
//   Widget _buildPenilaianList(MiniCexDetailData detail) {
//     if (detail.penilaian == null || detail.penilaian!.isEmpty) {
//       return const Text("Belum ada penilaian.");
//     }

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           "Daftar Penilaian",
//           style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//         ),
//         const SizedBox(height: 8),
//         ListView.separated(
//           shrinkWrap: true,
//           physics: const NeverScrollableScrollPhysics(),
//           itemCount: detail.penilaian!.length,
//           separatorBuilder: (_, __) => const Divider(),
//           itemBuilder: (context, index) {
//             final item = detail.penilaian![index];
//             return ListTile(
//               title: Text(item.itemPenilaian?.nama ?? "-"),
//               subtitle: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text("Kategori: ${item.itemPenilaian?.kategori ?? '-'}"),
//                   Text(
//                     "Nilai: ${item.nilai?.name ?? '-'} "
//                     "(${item.nilai?.romawiGrader ?? '-'})",
//                   ),
//                 ],
//               ),
//             );
//           },
//         ),
//       ],
//     );
//   }
// }

///////////////////////

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

import 'package:urolog/features/konsulen/mini_cex/model/expand_satu/mini_cex_expand_satu_response_model.dart';
import 'package:urolog/shared/common_widgets/custom_form_field.dart';
import 'package:urolog/shared/common_widgets/rating_selector.dart';
import 'package:urolog/shared/widgets/card_header.dart';
import 'package:urolog/shared/widgets/custom_title_form_text.dart';

class DetailMiniCekAssessmentScreen extends StatefulWidget {
  final String ujianId;
  final UjianData ujian;
  final String statusCard;
  final String slugID;

  const DetailMiniCekAssessmentScreen({
    super.key,
    required this.ujianId,
    required this.ujian,
    required this.statusCard,
    required this.slugID,
  });

  @override
  State<DetailMiniCekAssessmentScreen> createState() =>
      _DetailMiniCekAssessmentScreenState();
}

// ======================================================
//  DATA / HELPER
// ======================================================
final List<Map<String, String>> gradeOptions = [
  {'value': 'A', 'desc': '85-100: Superior'},
  {'value': 'A-', 'desc': '80-84: Superior'},
  {'value': 'B+', 'desc': '75-79: Satisfactory'},
  {'value': 'B', 'desc': '70-74: Satisfactory'},
  {'value': 'B-', 'desc': '65-69: Satisfactory'},
  {'value': 'C+', 'desc': '60-64: Satisfactory'},
  {'value': 'C', 'desc': '55-59: Not Satisfactory'},
  {'value': 'D', 'desc': '40-54: Not Satisfactory'},
  {'value': 'E', 'desc': '<40: Not Satisfactory'},
];

final List<String> sections = [
  'History Taking Skills',
  'Physical Examination Skills',
  'Clinical Decision Making',
  'Clinical Judgment',
  'Counseling Skills',
  'Organization/Efficiency',
  'Overall Clinical Competence',
];

Map<int, int?> selectedIndexMap = {};

// ======================================================
//  STATE
// ======================================================
class _DetailMiniCekAssessmentScreenState
    extends State<DetailMiniCekAssessmentScreen> {
  late List<bool> _expandedPanels;
  late AudioRecorder _recorder;
  late AudioPlayer _audioPlayer;

  bool _isRecording = false;
  String? _audioPath;

  @override
  void initState() {
    super.initState();
    _expandedPanels = List.filled(sections.length, false);
    _recorder = AudioRecorder();
    _audioPlayer = AudioPlayer();
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    _recorder.dispose();
    super.dispose();
  }

  // ======================================================
  //  DECORATION INPUT
  // ======================================================
  InputDecoration _blueInputDecoration({Widget? suffixIcon}) {
    return InputDecoration(
      filled: true,
      fillColor: const Color(0xFFE3F2FD),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFF1976D2)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFF1976D2)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFF0D47A1), width: 2),
      ),
      suffixIcon: suffixIcon,
    );
  }

  // ======================================================
  //  AUDIO HANDLER
  // ======================================================
  Future<void> _startRecording() async {
    try {
      final hasPermission = await _recorder.hasPermission();
      if (hasPermission) {
        final dir = await getTemporaryDirectory();
        final path =
            '${dir.path}/feedback_${DateTime.now().millisecondsSinceEpoch}.m4a';
        await _recorder.start(
          const RecordConfig(
            encoder: AudioEncoder.aacLc,
            bitRate: 128000,
            sampleRate: 44100,
          ),
          path: path,
        );
        setState(() {
          _isRecording = true;
          _audioPath = path;
        });
      }
    } catch (e) {
      debugPrint('Error starting recording: $e');
    }
  }

  Future<void> _stopRecording() async {
    try {
      final path = await _recorder.stop();
      setState(() {
        _isRecording = false;
        if (path != null) _audioPath = path;
      });
    } catch (e) {
      debugPrint('Error stopping recording: $e');
    }
  }

  Future<void> _playAudio() async {
    if (_audioPath != null && File(_audioPath!).existsSync()) {
      try {
        await _audioPlayer.setFilePath(_audioPath!);
        await _audioPlayer.play();
      } catch (e) {
        debugPrint('Error playing audio: $e');
      }
    }
  }

  // ======================================================
  //  REUSABLE UI
  // ======================================================
  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(width: 120, child: Text(label)),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  // ======================================================
  //  DIALOG
  // ======================================================
  void _showConfirmationDialog() {
    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            title: const Text("Confirmation"),
            content: const Text("Are you sure you want to submit?"),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Cancel"),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  _showSuccessDialog();
                },
                child: const Text("Completed"),
              ),
            ],
          ),
    );
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder:
          (_) => AlertDialog(
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(Icons.check_circle, color: Colors.green, size: 64),
                SizedBox(height: 12),
                Text(
                  "Submission Successful!",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
    );
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.of(context).popUntil((route) => route.isFirst);
    });
  }

  // ======================================================
  //  BUILD
  // ======================================================
  @override
  Widget build(BuildContext context) {
    final ujian = widget.ujian;
    final tanggal =
        ujian.tanggalWaktuDiajukan != null
            ? "${ujian.tanggalWaktuDiajukan!.day.toString().padLeft(2, '0')}-"
                "${ujian.tanggalWaktuDiajukan!.month.toString().padLeft(2, '0')}-"
                "${ujian.tanggalWaktuDiajukan!.year}"
            : "N/A";

    final waktu =
        ujian.tanggalWaktuDiajukan != null
            ? "${ujian.tanggalWaktuDiajukan!.hour.toString().padLeft(2, '0')}:"
                "${ujian.tanggalWaktuDiajukan!.minute.toString().padLeft(2, '0')}"
            : "N/A";

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mini CEX'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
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
                  profileImage: Icons.person,
                  name: ujian.namaUjian ?? "-",
                  position: ujian.namaKonsulen ?? "-",
                  semester: "Semester ?",
                  university: "Universitas Indonesia",
                  notificationIcon: false,
                  notificationIconData: Icons.notifications_none,
                ),

                // Info Card
                Card(
                  color: const Color(0xFFFFF6DA),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildRow("Date", tanggal),
                        _buildRow("Time", waktu),
                        _buildRow("Procedure", ujian.namaUjian ?? "-"),
                        _buildRow("Entrustment Level", widget.statusCard),
                        _buildRow("Notes", ujian.desc ?? "-"),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // Expansion Panels
                ExpansionPanelList(
                  expansionCallback: (i, isExpanded) {
                    setState(() {
                      _expandedPanels[i] = !_expandedPanels[i];
                    });
                  },
                  children: List.generate(sections.length, (index) {
                    return ExpansionPanel(
                      isExpanded: _expandedPanels[index],
                      headerBuilder:
                          (_, __) => ListTile(
                            title: Text("${index + 1}. ${sections[index]}"),
                          ),
                      body: Column(
                        children:
                            gradeOptions.map((option) {
                              final gradeIndex = gradeOptions.indexOf(option);
                              return GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedIndexMap[index] = gradeIndex;
                                  });
                                },
                                child: Row(
                                  children: [
                                    Container(
                                      width: 36,
                                      height: 36,
                                      alignment: Alignment.center,
                                      margin: const EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        color:
                                            selectedIndexMap[index] ==
                                                    gradeIndex
                                                ? const Color(0xFF1976D2)
                                                : const Color(0xFFE3F2FD),
                                        borderRadius: BorderRadius.circular(6),
                                        border: Border.all(
                                          color:
                                              selectedIndexMap[index] ==
                                                      gradeIndex
                                                  ? const Color(0xFF1976D2)
                                                  : const Color(0xFF90CAF9),
                                        ),
                                      ),
                                      child: Text(
                                        option['value']!,
                                        style: TextStyle(
                                          color:
                                              selectedIndexMap[index] ==
                                                      gradeIndex
                                                  ? Colors.white
                                                  : const Color(0xFF1976D2),
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    Expanded(child: Text(option['desc']!)),
                                  ],
                                ),
                              );
                            }).toList(),
                      ),
                    );
                  }),
                ),

                const SizedBox(height: 16),

                // Final Evaluation
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Final Evaluation",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 8),

                // Overall Score
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(width: 140, child: Text("Overall Score")),
                    Expanded(
                      child: SizedBox(
                        height: 40,
                        child: TextFormField(
                          decoration: _blueInputDecoration(),
                          onChanged: (val) {},
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Time Mini CEX
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Time Mini CEX",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 8),

                // Observation
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(width: 140, child: Text("Observation")),
                    Expanded(
                      child: SizedBox(
                        height: 40,
                        child: TextFormField(
                          keyboardType: TextInputType.number,
                          decoration: _blueInputDecoration(
                            suffixIcon: const Icon(
                              Icons.access_time,
                              color: Color(0xFF1976D2),
                            ),
                          ),
                          onChanged: (val) {},
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Feedback
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(width: 140, child: Text("Feedback")),
                    Expanded(
                      child: SizedBox(
                        height: 40,
                        child: TextFormField(
                          keyboardType: TextInputType.number,
                          decoration: _blueInputDecoration(
                            suffixIcon: const Icon(
                              Icons.access_time,
                              color: Color(0xFF1976D2),
                            ),
                          ),
                          onChanged: (val) {},
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Satisfaction
                CustomTitleFormText(text: "Accessor Satisfaction with MiniCEX"),
                RatingSelector(onChanged: (val) {}),
                const SizedBox(height: 16),

                // Feedback + Audio
                Row(
                  children: [
                    Expanded(
                      child: CustomFormField(
                        hintText: "Enter your feedback here",
                        onChanged: (v) {},
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        _isRecording ? Icons.stop : Icons.mic,
                        color: Colors.blue,
                      ),
                      onPressed:
                          _isRecording ? _stopRecording : _startRecording,
                    ),
                    IconButton(
                      icon: const Icon(Icons.play_arrow, color: Colors.green),
                      onPressed: _audioPath != null ? _playAudio : null,
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // Submit Button
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF084287),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                  ),
                  onPressed: _showConfirmationDialog,
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                    child: Text("Approve", style: TextStyle(fontSize: 16)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
