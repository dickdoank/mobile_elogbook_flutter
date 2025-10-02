// lib/features/konsulen/epa_assessment/presentation/view/approve_assessment_screen.dart
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:record/record.dart';

import 'package:urolog/shared/widgets/card_header.dart';
import 'package:urolog/shared/widgets/custom_app_bar.dart';

// Router helper (untuk toEpaKonsulen)
import 'package:urolog/app/router/config/route_extention.dart';

// Detail Log VM & Model
import 'package:urolog/features/ppds/pending_assesment/model/log_practice_detail_response_model.dart';
import '../../../../ppds/notifikasi/presentation/view_model/notifcation_view_model.dart';
import '../../../../ppds/pending_assesment/presentation/view_model/log_practice_detail_view_model.dart';

// Level VM & Model
import 'package:urolog/features/konsulen/epa_assessment/presentation/view_model/epa_detail_view_model.dart';
import 'package:urolog/features/ppds/epa_assessment/model/level_of_complexity_response_model.dart';

// Accept VM
import 'package:urolog/features/konsulen/epa_assessment/presentation/view_model/status_log_view_model_konsulen.dart';
import 'package:urolog/database/model/epa_assesment/status_log_request_model_konsulen.dart';

class ApproveAssessmentScreen extends StatefulWidget {
  final int logId;
  const ApproveAssessmentScreen({super.key, required this.logId});

  @override
  State<ApproveAssessmentScreen> createState() =>
      _ApproveAssessmentScreenBodyState();
}

class _ApproveAssessmentScreenBodyState extends State<ApproveAssessmentScreen> {
  // Pilihan user (index sesuai urutan dari BE)
  int _selectedComplexity = -1;
  int _selectedEntrustment = -1;
  String? _selectedEntrustmentValue;

  // Audio
  final AudioRecorder _recorder = AudioRecorder();
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _isRecording = false;
  String? _audioPath;

  bool _submitting = false; // loading state untuk submit

  @override
  void dispose() {
    _audioPlayer.dispose();
    _recorder.dispose();
    super.dispose();
  }

  int? _getMahasiswaUserId(LogPracticeDetailDataResponse data) {
    final userIdStr = data.mahasiswaPraktik?.mahasiswa?.userId?.toString();
    return int.tryParse(userIdStr ?? '');
  }

  String _getMahasiswaNama(LogPracticeDetailDataResponse data) {
    return (data.mahasiswaPraktik?.mahasiswa?.nama ?? '').trim();
  }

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

  @override
  Widget build(BuildContext context) {
    // Provider disuntik langsung di build supaya screen bisa dipakai dari route apa pun
    return MultiProvider(
      providers: [
        // Detail log
        ChangeNotifierProvider(
          create:
              (_) => LogPracticalDetailViewModel()..fetchDetail(widget.logId),
        ),
        // Level difficulty + entrustment
        ChangeNotifierProvider(
          create:
              (_) =>
                  EpaDetailViewModel()
                    ..fetchLevelsDifficulty()
                    ..fetchLevelsEntrustment(),
        ),
        // Status log + accept action
        ChangeNotifierProvider(
          create:
              (_) =>
                  StatusLogViewModelKonsulen()..fetch(
                    StatusLogRequestModelKonsulen(
                      filterData: true,
                      keyName: "category|type",
                      keyOperator: "=|=",
                      keyValue: "Log Praktik|Praktik",
                      orderBy: "id",
                      orderType: "asc",
                    ),
                  ),
        ),
      ],
      child: Consumer3<
        LogPracticalDetailViewModel,
        EpaDetailViewModel,
        StatusLogViewModelKonsulen
      >(
        builder: (context, vmDetail, vmLevels, vmStatus, _) {
          final appBar = CustomAppBar(
            title: 'Assessment',
            onBackPressed: () => Navigator.of(context).pop(),
          );

          // Loading awal
          if (vmDetail.isLoading || vmLevels.isLoadingLevels) {
            return Scaffold(
              appBar: appBar,
              body: const Center(child: CircularProgressIndicator()),
            );
          }

          // Error detail
          if (vmDetail.error != null) {
            return Scaffold(
              appBar: appBar,
              body: Center(child: Text('Error: ${vmDetail.error}')),
            );
          }

          final data =
              vmDetail.data.data ?? LogPracticeDetailDataResponse.empty();

          // Level lists dari BE
          final List<DataLevelOfComplexity> diffItems =
              vmLevels.difficultyLevels.data;
          final List<DataLevelOfComplexity> entrItems =
              vmLevels.entrustmentLevels.data;

          final levelsError = vmLevels.errorLevels;

          return Scaffold(
            appBar: appBar,
            body: Stack(
              children: [
                _buildContent(
                  context: context,
                  data: data,
                  difficultyItems: diffItems,
                  entrustmentItems: entrItems,
                  levelsError: levelsError,
                  onTapApprove:
                      () => _onApprovePressed(
                        context,
                        vmStatus,
                        diffItems,
                        entrItems,
                      ),
                ),
                if (_submitting || vmStatus.isLoading)
                  Container(
                    color: Colors.black12,
                    child: const Center(child: CircularProgressIndicator()),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _onApprovePressed(
    BuildContext context,
    StatusLogViewModelKonsulen vmStatus,
    List<DataLevelOfComplexity> diffItems,
    List<DataLevelOfComplexity> entrItems,
  ) async {
    // Validasi pilihan
    if (_selectedComplexity < 0 || _selectedComplexity >= diffItems.length) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pilih Level of Complexity terlebih dahulu'),
        ),
      );
      return;
    }
    if (_selectedEntrustment < 0 || _selectedEntrustment >= entrItems.length) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pilih Entrustment Level terlebih dahulu'),
        ),
      );
      return;
    }

    // Ambil ratingIds dari item terpilih (id dari BE)
    final int difficultyId = diffItems[_selectedComplexity].id;
    final int entrustmentId = entrItems[_selectedEntrustment].id;
    final List<int> ratingIds = [difficultyId, entrustmentId];

    // Konfirmasi
    final ok = await showDialog<bool>(
      context: context,
      builder:
          (_) => AlertDialog(
            title: const Text('Confirmation', textAlign: TextAlign.center),
            content: const Text(
              'Are you sure you want to submit this assessment?',
              textAlign: TextAlign.center,
            ),
            actionsAlignment: MainAxisAlignment.center,
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Submit'),
              ),
            ],
          ),
    );

    if (ok != true) return;

    setState(() => _submitting = true);

    try {
      await vmStatus.acceptEpa(
        logPraktikId: widget.logId,
        ratingIds: ratingIds,
        file: null,
      );

      if (!mounted) return;
      final vmDetail = context.read<LogPracticalDetailViewModel>();
      final data = vmDetail.data.data ?? LogPracticeDetailDataResponse.empty();
      final receiverId = _getMahasiswaUserId(data);
      final mahasiswaNama = _getMahasiswaNama(data);

      if (receiverId != null && receiverId > 0) {
        // pastikan VM notifikasi sudah diprovidenya di atas (atau di root)
        final notifVm = context.read<NotificationPushMessageViewModel>();
        // kirim tanpa blocking proses — kalau gagal, lanjut saja
        await notifVm.send(
          userId: receiverId,
          title: 'EPA Disetujui',
          body:
              'Penilaian untuk log "${data.namaKegiatan ?? '-'}" '
              'telah disetujui oleh konsulen. '
              '${mahasiswaNama.isNotEmpty ? 'Halo $mahasiswaNama! ' : ''}🎉',
        );
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Assessment approved successfully ✅'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.green,
          duration: Duration(seconds: 2),
        ),
      );

      await Future.delayed(const Duration(milliseconds: 400));

      nav.toNavigation();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Gagal kirim penilaian: $e')));
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  Widget _buildContent({
    required BuildContext context,
    required LogPracticeDetailDataResponse data,
    required List<DataLevelOfComplexity> difficultyItems,
    required List<DataLevelOfComplexity> entrustmentItems,
    required String? levelsError,
    required VoidCallback onTapApprove,
  }) {
    return SingleChildScrollView(
      child: SafeArea(
        child: Container(
          color: Colors.white,
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 0.h),
          child: Column(
            children: [
              SizedBox(height: 5.h),

              /// Header profil (ambil dari data)
              CardHeader(
                profileImage: Icons.person,
                name: data.mahasiswaPraktik?.mahasiswa?.nama ?? '-',
                position: 'PPDS Urologi',
                semester:
                    'Semester ${data.mahasiswaPraktik?.mahasiswa?.tahunAngkatan ?? '-'}',
                university:
                    data.mahasiswaPraktik?.mahasiswa?.universitasId ??
                    'Universitas',
                notificationIcon: false,
                notificationIconData: Icons.notifications_none,
              ),

              /// Ringkasan log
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
                      _rowBetween('Procedure Log', data.namaKegiatan ?? '-'),
                      const SizedBox(height: 6),
                      _rowBetween('Patient', data.patientName ?? '-'),
                      const SizedBox(height: 6),
                      _rowBetween(
                        'Date',
                        (data.tanggalWaktuLog != null)
                            ? '${data.tanggalWaktuLog}'
                            : '-',
                      ),
                      const SizedBox(height: 6),
                      _rowBetween('Procedure', data.tindakan?.nama ?? '-'),
                      const SizedBox(height: 6),
                      const Align(
                        alignment: AlignmentDirectional(-1, 0),
                        child: Padding(
                          padding: EdgeInsets.only(top: 4.0),
                          child: Text('Notes'),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        padding: const EdgeInsets.all(10),
                        child: Text(
                          data.selfReflection?.isNotEmpty == true
                              ? data.selfReflection!
                              : 'No notes',
                          textAlign: TextAlign.left,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              if (levelsError != null && levelsError.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  '⚠️ Gagal memuat level: $levelsError',
                  style: const TextStyle(color: Colors.red, fontSize: 12),
                ),
              ],

              SizedBox(height: 5.h),

              /// Form assessment (pakai data dari BE)
              Padding(
                padding: const EdgeInsets.all(4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ========== Difficulty ==========
                    Text(
                      "Level of Complexity",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14.sp,
                      ),
                    ),
                    const SizedBox(height: 16),

                    if (difficultyItems.isEmpty)
                      const Text(
                        'No items available level of complexity.',
                        style: TextStyle(fontSize: 12),
                      )
                    else
                      SizedBox(
                        height: 70,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: difficultyItems.length,
                          separatorBuilder:
                              (_, __) => const SizedBox(width: 10),
                          itemBuilder: (context, idx) {
                            final item =
                                difficultyItems[idx]; // name, desc, type, groub
                            final isSelected = _selectedComplexity == idx;
                            return GestureDetector(
                              onTap:
                                  () =>
                                      setState(() => _selectedComplexity = idx),
                              child: Card(
                                color:
                                    isSelected
                                        ? const Color(0xFFB0D8F0)
                                        : const Color(0xFFF6DA99),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  side: BorderSide(
                                    color:
                                        isSelected
                                            ? const Color(0xFFB0D8F0)
                                            : Colors.grey.shade300,
                                    width: 2,
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 8,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Radio<int>(
                                        value: idx,
                                        groupValue: _selectedComplexity,
                                        activeColor: Colors.blue,
                                        onChanged:
                                            (v) => setState(
                                              () => _selectedComplexity = v!,
                                            ),
                                      ),
                                      Text(
                                        item.name,
                                        style: const TextStyle(fontSize: 13),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                    const SizedBox(height: 16),

                    // ========== Entrustment ==========
                    Text(
                      "Entrusment Level",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14.sp,
                      ),
                    ),
                    const SizedBox(height: 16),

                    if (entrustmentItems.isEmpty)
                      const Text(
                        'No items available entrustment level.',
                        style: TextStyle(fontSize: 12),
                      )
                    else
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: entrustmentItems.length,
                        itemBuilder: (context, idx) {
                          final e = entrustmentItems[idx];
                          final label = e.name;
                          final value = (e.desc).isNotEmpty ? e.desc : e.name;
                          return RadioListTile<String>(
                            value: value,
                            groupValue: _selectedEntrustmentValue,
                            onChanged: (val) {
                              setState(() {
                                _selectedEntrustment = idx;
                                _selectedEntrustmentValue = val;
                              });
                            },
                            title: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  label,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                if ((e.desc).isNotEmpty) Text(e.desc),
                              ],
                            ),
                            activeColor: Colors.blue,
                          );
                        },
                      ),

                    const SizedBox(height: 16),

                    // ========== Feedback + Audio ==========
                    Text(
                      "Feedback (Opsional)",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14.sp,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const Expanded(
                          child: _FeedbackTextField(
                            onChanged: null, // sambung ke state bila perlu
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          icon: Icon(_isRecording ? Icons.stop : Icons.mic),
                          color: Colors.blue,
                          onPressed:
                              _isRecording ? _stopRecording : _startRecording,
                        ),
                        IconButton(
                          icon: const Icon(Icons.play_arrow),
                          color: Colors.green,
                          onPressed: _audioPath != null ? _playAudio : null,
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // ========== Submit ==========
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.all(10),
                            backgroundColor: const Color(0xFF084287),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(50),
                            ),
                          ),
                          onPressed: onTapApprove,
                          child: const Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 30,
                              vertical: 10,
                            ),
                            child: Text(
                              'Approve',
                              style: TextStyle(fontSize: 16),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Widget _rowBetween(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.right,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}

/// TextField feedback yang rapi (biar file utama lebih bersih)
class _FeedbackTextField extends StatelessWidget {
  final ValueChanged<String>? onChanged;
  const _FeedbackTextField({this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextField(
      maxLines: 3,
      decoration: InputDecoration(
        hintText: "Enter your feedback here",
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.all(12),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      onChanged: onChanged,
    );
  }
}
