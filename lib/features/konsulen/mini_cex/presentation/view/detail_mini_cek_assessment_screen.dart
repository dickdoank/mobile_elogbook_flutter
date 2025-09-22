// detail_mini_cek_assessment_screen.dart
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:record/record.dart';

import 'package:urolog/shared/common_widgets/custom_form_field.dart';
import 'package:urolog/shared/widgets/card_header.dart';
import 'package:urolog/shared/widgets/custom_title_form_text.dart';

import '../../model/penilaian_mini_cex_request_modek.dart';

import '../../model/penilaian_minicex_response_model.dart';
import '../view_model/mini_cex_penilaian_view_model.dart';
import '../view_model/minicex_detail_konsulen_view_model.dart';

class DetailMiniCekAssessmentScreen extends StatefulWidget {
  final String slugID;
  final String statusCard;

  const DetailMiniCekAssessmentScreen({
    super.key,
    required this.slugID,
    required this.statusCard,
  });

  @override
  State<DetailMiniCekAssessmentScreen> createState() =>
      _DetailMiniCekAssessmentScreenState();
}

// untuk menyimpan pilihan per panel (pakai id item dari API)
Map<int, int?> selectedIndexMap = {};
Map<int, int?> selectedOrderMap = {}; // tambahan untuk simpan "order"

class _DetailMiniCekAssessmentScreenState
    extends State<DetailMiniCekAssessmentScreen> {
  late List<bool> _expandedPanels;
  late AudioRecorder _recorder;
  late AudioPlayer _audioPlayer;

  bool _isRecording = false;
  String? _audioPath;

  // ===== pilihan rating (dynamic)
  int? _selectedRatingId;

  @override
  void initState() {
    super.initState();
    _expandedPanels = <bool>[];
    _recorder = AudioRecorder();
    _audioPlayer = AudioPlayer();

    Future.microtask(() {
      // Detail ujian
      context.read<ApproveMiniCexViewModel>().fetchDetail(widget.slugID);

      final req = MiniCexPenilaianRequest(
        filterData: true,
        keyName: "kategori",
        keyOperator: "=",
        keyValue: "Penilaian Mini-CEK",
        orderBy: "id",
        orderType: "asc",
        showRelatedData: true,
        excludedRelations: const ["praktikMahasiswa"],
        additionalRelations: const ["setPenilaian"],
      );
      context.read<MiniCexPenilaianViewModel>().fetchPenilaian(req);

      context.read<ApproveMiniCexViewModel>().loadRating();
    });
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

  double _calculateOverallScore(PenilaianMiniCexResponseModel? response) {
    if (response == null ||
        response.dataCount == null ||
        response.dataCount == 0) {
      return 0;
    }

    int totalOrder = 0;
    int count = 0;

    selectedOrderMap.forEach((_, order) {
      if (order != null) {
        totalOrder += order;
        count++;
      }
    });

    if (count == 0) return 0;

    return totalOrder / response.dataCount!;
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
    final penilaianVm = context.watch<MiniCexPenilaianViewModel>();

    return Consumer<ApproveMiniCexViewModel>(
      builder: (context, vm, _) {
        // Loading dari salah satu VM
        if (vm.isLoading || penilaianVm.isLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // Error dari salah satu VM
        final err = vm.errorMessage ?? penilaianVm.errorMessage;
        if (err != null) {
          return Scaffold(body: Center(child: Text("Error: $err")));
        }

        final data = vm.detail;
        if (data == null) {
          return const Scaffold(body: Center(child: Text("No data")));
        }

        final penilaianList = penilaianVm.detail?.data ?? [];

        // Sinkronkan jumlah panel dengan panjang penilaianList
        if (_expandedPanels.length != penilaianList.length) {
          _expandedPanels = List<bool>.filled(penilaianList.length, false);
        }

        final tanggal = data.tanggalWaktuDilakukan ?? "-";
        final waktu =
            data.tanggalWaktuDilakukan != null
                ? data.tanggalWaktuDilakukan!.substring(11, 16)
                : "-";

        final overallScore = _calculateOverallScore(penilaianVm.detail);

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
                      name: data.namaMahasiswa ?? "-",
                      position: "PPDS Urologi",
                      semester: "Semester ?",
                      university: data.mahasiswaUniv ?? "-",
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
                            _buildRow("Procedure", data.namaFocus ?? "-"),
                            _buildRow("Entrustment Level", widget.statusCard),
                            _buildRow("Notes", data.desc ?? "-"),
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
                      children: List.generate(penilaianList.length, (index) {
                        final penilaian = penilaianList[index];
                        final items = penilaian.setPenilaian ?? [];

                        return ExpansionPanel(
                          isExpanded: _expandedPanels[index],
                          headerBuilder:
                              (_, __) => ListTile(
                                title: Text(
                                  "${index + 1}. ${penilaian.nama ?? '-'}",
                                ),
                                subtitle: Text(penilaian.deskripsi ?? ""),
                              ),
                          body: Column(
                            children:
                                items.map((item) {
                                  return GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        selectedIndexMap[index] = item.id;
                                        selectedOrderMap[index] = int.tryParse(
                                          item.order ?? '0',
                                        );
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
                                                        item.id
                                                    ? const Color(0xFF1976D2)
                                                    : const Color(0xFFE3F2FD),
                                            borderRadius: BorderRadius.circular(
                                              6,
                                            ),
                                            border: Border.all(
                                              color:
                                                  selectedIndexMap[index] ==
                                                          item.id
                                                      ? const Color(0xFF1976D2)
                                                      : const Color(0xFF90CAF9),
                                            ),
                                          ),
                                          child: Text(
                                            item.romawiGrader ?? "-",
                                            style: TextStyle(
                                              color:
                                                  selectedIndexMap[index] ==
                                                          item.id
                                                      ? Colors.white
                                                      : const Color(0xFF1976D2),
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          child: Text(item.desc?.name ?? ""),
                                        ),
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
                        const SizedBox(
                          width: 140,
                          child: Text("Overall Score"),
                        ),
                        Expanded(
                          child: SizedBox(
                            height: 40,
                            child: TextFormField(
                              readOnly: true,
                              controller: TextEditingController(
                                text: overallScore.toStringAsFixed(2),
                              ),
                              decoration: _blueInputDecoration(),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Observation + Feedback
                    Row(
                      children: [
                        const SizedBox(width: 140, child: Text("Observation")),
                        Expanded(
                          child: TextFormField(
                            decoration: _blueInputDecoration(),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const SizedBox(width: 140, child: Text("Feedback")),
                        Expanded(
                          child: TextFormField(
                            decoration: _blueInputDecoration(),
                          ),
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
                        padding: EdgeInsets.symmetric(
                          horizontal: 40,
                          vertical: 12,
                        ),
                        child: Text("Approve", style: TextStyle(fontSize: 16)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
