import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:record/record.dart';
import 'package:just_audio/just_audio.dart';
import 'package:urolog/app/router/config/route_extention.dart';

import 'package:urolog/shared/widgets/card_header.dart';

import '../view_model/minicex_detail_konsulen_view_model.dart';

class ApproveMiniCexScreen extends StatefulWidget {
  final String slugID; // 👈 kita lempar slugID ke sini
  const ApproveMiniCexScreen({super.key, required this.slugID});

  @override
  State<ApproveMiniCexScreen> createState() => _ApproveMiniCexScreenBodyState();
}

class _ApproveMiniCexScreenBodyState extends State<ApproveMiniCexScreen> {
  late List<bool> _expandedPanels;
  final AudioRecorder _recorder = AudioRecorder();
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _isRecording = false;
  String? _audioPath;

  @override
  void initState() {
    super.initState();
    _expandedPanels = List.filled(sections.length, false);
    Future.microtask(() {
      context.read<ApproveMiniCexViewModel>().fetchDetail(widget.slugID);
    });
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    _recorder.dispose();
    super.dispose();
  }

  Future<void> _startRecording() async {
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
  }

  Future<void> _stopRecording() async {
    final path = await _recorder.stop();
    setState(() {
      _isRecording = false;
      if (path != null) _audioPath = path;
    });
  }

  Future<void> _playAudio() async {
    if (_audioPath != null && File(_audioPath!).existsSync()) {
      await _audioPlayer.setFilePath(_audioPath!);
      await _audioPlayer.play();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ApproveMiniCexViewModel>(
      builder: (context, vm, _) {
        if (vm.isLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (vm.errorMessage != null) {
          return Scaffold(
            body: Center(child: Text("Error: ${vm.errorMessage}")),
          );
        }

        final data = vm.detail;
        if (data == null) {
          return const Scaffold(
            body: Center(child: Text("No items available")),
          );
        }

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
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  children: [
                    SizedBox(height: 5.h),
                    CardHeader(
                      profileImage: Icons.home,
                      name: data.namaMahasiswa ?? "-",
                      position: "PPDS Urologi",
                      semester: "Semester ?", // bisa mapping dari profile
                      university: data.mahasiswaUniv ?? "-",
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
                            _rowLabelValue("Procedure Log", "Detail", () {
                              nav.toFilledApprovedMiniCexKonsulen();
                            }),
                            _rowLabelValue(
                              "Date",
                              data.tanggalWaktuDilakukan ?? "-",
                            ),
                            _rowLabelValue("Procedure", data.namaFocus ?? "-"),
                            _rowLabelValue(
                              "Entrustment Level",
                              "Indirect Supervision",
                            ),
                            _rowLabelValue("Notes", data.desc ?? "-"),
                          ],
                        ),
                      ),
                    ),
                    // 👉 lanjut ke bagian assessment seperti sebelumnya...
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _rowLabelValue(String label, String value, [VoidCallback? onTap]) {
    if (onTap != null) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          OutlinedButton.icon(
            onPressed: onTap,
            icon: const Text(
              'Detail',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
            label: const Icon(Icons.arrow_forward_ios, size: 12),
          ),
        ],
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

// dummy untuk sections supaya tetap compile (kamu sudah punya di file lain)
final List<String> sections = [
  'History Taking Skills',
  'Physical Examination Skills',
  'Clinical Decision Making',
  'Clinical Judgment',
  'Counseling Skills',
  'Organization/Efficiency',
  'Overall Clinical Competence',
];
