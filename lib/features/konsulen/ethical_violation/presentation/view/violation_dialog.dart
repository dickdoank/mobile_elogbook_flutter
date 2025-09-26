import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
import 'package:provider/provider.dart';
import 'package:urolog/features/konsulen/ethical_violation/presentation/viewModel/violation_dialog_viewmodel.dart';

class ViolationDialogFinal extends StatefulWidget {
  final String idMahasiswa;
  const ViolationDialogFinal({super.key, required this.idMahasiswa});

  @override
  State<ViolationDialogFinal> createState() => _ViolationDialogFinalState();
}

class _ViolationDialogFinalState extends State<ViolationDialogFinal> {
  final TextEditingController _noteController = TextEditingController();
  DateTime selectedDate = DateTime.now();

  final AudioRecorder _recorder = AudioRecorder();
  final AudioPlayer _audioPlayer = AudioPlayer();

  bool _isRecording = false;
  bool _isPlaying = false;
  bool _recordSaved = false;
  String? _audioPath;
  Duration _recordDuration = Duration.zero;
  Timer? _timer;
  StreamSubscription<PlayerState>? _playerSub;

  @override
  void dispose() {
    _timer?.cancel();
    _playerSub?.cancel();
    _audioPlayer.dispose();
    _recorder.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ViolationViewModel(),
      child: Consumer<ViolationViewModel>(
        builder: (context, vm, _) {
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            contentPadding: const EdgeInsets.all(20),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Ethical Violation',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  const SizedBox(height: 16),
                  _buildDatePicker(),
                  const SizedBox(height: 16),
                  _buildNoteField(),
                  if (_isRecording) const SizedBox(height: 16),
                  if (_isRecording) _buildRecordingIndicator(),
                  if (_recordSaved) const SizedBox(height: 16),
                  if (_recordSaved) _buildRecordSavedIndicator(),
                  if (vm.errorMessage != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      vm.errorMessage!,
                      style: const TextStyle(color: Colors.red),
                    ),
                  ],
                  const SizedBox(height: 24),
                  _buildButtons(context, vm),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDatePicker() {
    return GestureDetector(
      onTap: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: selectedDate,
          firstDate: DateTime(2020),
          lastDate: DateTime(2030),
        );
        if (picked != null) setState(() => selectedDate = picked);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFFEAF5FF),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                "${selectedDate.day.toString().padLeft(2, '0')}-"
                "${selectedDate.month.toString().padLeft(2, '0')}-"
                "${selectedDate.year}",
                style: const TextStyle(fontSize: 16),
              ),
            ),
            const Icon(Icons.calendar_today_outlined, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildNoteField() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _noteController,
            minLines: 1, // minimal 3 baris
            maxLines:
                null, // tidak dibatasi, bisa nambah baris sesuai panjang teks
            style: const TextStyle(
              fontSize: 13, // ukuran teks input
            ),
            decoration: const InputDecoration(
              hintText: "Enter your feedback",
              hintStyle: TextStyle(
                fontSize: 12, // ukuran hint lebih kecil
                color: Colors.grey, // opsional, biar lebih soft
              ),
              border: OutlineInputBorder(),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 12,
              ),
            ),
          ),
        ),
        // Expanded(
        //   child: TextField(
        //     controller: _noteController,
        //     decoration: const InputDecoration(
        //       hintText: "Enter your feedback",
        //       border: OutlineInputBorder(),
        //     ),
        //   ),
        // ),
        const SizedBox(width: 8),
        IconButton(
          icon: Icon(_isRecording ? Icons.stop : Icons.mic),
          color: Colors.blue,
          onPressed: () => _isRecording ? _stopRecording() : _startRecording(),
        ),
        IconButton(
          icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow),
          color: Colors.green,
          onPressed:
              (_audioPath != null && _recordSaved) ? _playPauseAudio : null,
        ),
      ],
    );
  }

  Widget _buildRecordingIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: const BoxDecoration(
            color: Colors.red,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          "Recording... ${_recordDuration.inSeconds}s",
          style: const TextStyle(color: Colors.red),
        ),
      ],
    );
  }

  Widget _buildRecordSavedIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        Icon(Icons.check_circle, color: Colors.green),
        SizedBox(width: 8),
        Text("Recording saved ✅", style: TextStyle(color: Colors.green)),
      ],
    );
  }

  Widget _buildButtons(BuildContext context, ViolationViewModel vm) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: vm.isLoading ? null : () => Navigator.of(context).pop(),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey.shade400,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text("Back"),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ElevatedButton(
            onPressed:
                (vm.isLoading || !_recordSaved)
                    ? null
                    : () async {
                      if (_audioPath == null) return;

                      await vm.submit(
                        mahasiswaId: widget.idMahasiswa,
                        feedbackFile: File(_audioPath!),
                        notes: _noteController.text,
                        recorderDate: selectedDate,
                      );

                      if (vm.isSuccess && mounted) {
                        showSuccessDialog(context);
                      }
                    },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue.shade800,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child:
                vm.isLoading
                    ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                    : const Text("Submit"),
          ),
        ),
      ],
    );
  }

  Future<void> _startRecording() async {
    try {
      final hasPermission = await _recorder.hasPermission();
      if (!hasPermission) return;

      final dir = await getTemporaryDirectory();
      final path =
          '${dir.path}/feedback_${DateTime.now().millisecondsSinceEpoch}.wav';

      await _recorder.start(
        const RecordConfig(encoder: AudioEncoder.wav, sampleRate: 44100),
        path: path,
      );
      setState(() {
        _isRecording = true;
        _audioPath = path;
        _recordDuration = Duration.zero;
        _recordSaved = false;
      });

      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        setState(() => _recordDuration += const Duration(seconds: 1));
      });
    } catch (e) {
      debugPrint("Error starting recording: $e");
    }
  }

  Future<void> _stopRecording() async {
    try {
      final path = await _recorder.stop();
      _timer?.cancel();
      setState(() {
        _isRecording = false;
        if (path != null) _audioPath = path;
        _recordSaved = true;
      });
    } catch (e) {
      debugPrint("Error stopping recording: $e");
    }
  }

  Future<void> _playPauseAudio() async {
    if (_audioPath == null) return;
    try {
      if (!_isPlaying) {
        await _audioPlayer.setFilePath(_audioPath!);
        await _audioPlayer.play();
        setState(() => _isPlaying = true);

        _playerSub?.cancel();
        _playerSub = _audioPlayer.playerStateStream.listen((state) {
          if (state.processingState == ProcessingState.completed) {
            setState(() => _isPlaying = false);
          }
        });
      } else {
        await _audioPlayer.pause();
        setState(() => _isPlaying = false);
      }
    } catch (e) {
      debugPrint("Error playing audio: $e");
    }
  }

  // === Custom Success Dialog dengan animasi ===
  void showSuccessDialog(BuildContext context) {
    showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierLabel: "Success",
      barrierColor: Colors.black54,
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (ctx, anim1, anim2) {
        return const SizedBox.shrink(); // kosong, diganti di transitionBuilder
      },
      transitionBuilder: (ctx, anim1, anim2, child) {
        return Transform.scale(
          scale: Curves.easeOutBack.transform(anim1.value),
          child: Opacity(
            opacity: anim1.value,
            child: _PulseSuccessDialog(parentContext: context),
          ),
        );
      },
    );
  }
}

/// Dialog sukses dengan animasi pulse pada ikon check
class _PulseSuccessDialog extends StatefulWidget {
  final BuildContext parentContext;
  const _PulseSuccessDialog({required this.parentContext});

  @override
  State<_PulseSuccessDialog> createState() => _PulseSuccessDialogState();
}

class _PulseSuccessDialogState extends State<_PulseSuccessDialog>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _pulseAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat(reverse: true);

    _pulseAnim = Tween<double>(
      begin: 1.0,
      end: 1.2,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ScaleTransition(
              scale: _pulseAnim,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.blue.shade900, width: 2),
                ),
                child: Icon(Icons.check, color: Colors.blue.shade900, size: 40),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              "feedback success",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade900,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () {
                  Navigator.of(context).pop(); // tutup dialog
                  Navigator.of(widget.parentContext).pop(true); // balik screen
                },
                child: const Text(
                  "Ok",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/*
import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
import 'package:provider/provider.dart';
import 'package:urolog/features/konsulen/ethical_violation/presentation/viewModel/violation_dialog_viewmodel.dart';

class ViolationDialogFinal extends StatefulWidget {
  final String idMahasiswa;
  const ViolationDialogFinal({super.key, required this.idMahasiswa});

  @override
  State<ViolationDialogFinal> createState() => _ViolationDialogFinalState();
}

class _ViolationDialogFinalState extends State<ViolationDialogFinal> {
  final TextEditingController _noteController = TextEditingController();
  DateTime selectedDate = DateTime.now();

  final AudioRecorder _recorder = AudioRecorder();
  final AudioPlayer _audioPlayer = AudioPlayer();

  bool _isRecording = false;
  bool _isPlaying = false;
  bool _recordSaved = false;
  String? _audioPath;
  Duration _recordDuration = Duration.zero;
  Timer? _timer;
  StreamSubscription<PlayerState>? _playerSub;

  @override
  void dispose() {
    _timer?.cancel();
    _playerSub?.cancel();
    _audioPlayer.dispose();
    _recorder.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ViolationViewModel(),
      child: Consumer<ViolationViewModel>(
        builder: (context, vm, _) {
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            contentPadding: const EdgeInsets.all(20),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Ethical Violation',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  const SizedBox(height: 16),
                  _buildDatePicker(),
                  const SizedBox(height: 16),
                  _buildNoteField(),
                  if (_isRecording) const SizedBox(height: 16),
                  if (_isRecording) _buildRecordingIndicator(),
                  if (_recordSaved) const SizedBox(height: 16),
                  if (_recordSaved) _buildRecordSavedIndicator(),
                  if (vm.errorMessage != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      vm.errorMessage!,
                      style: const TextStyle(color: Colors.red),
                    ),
                  ],
                  const SizedBox(height: 24),
                  _buildButtons(context, vm),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDatePicker() {
    return GestureDetector(
      onTap: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: selectedDate,
          firstDate: DateTime(2020),
          lastDate: DateTime(2030),
        );
        if (picked != null) setState(() => selectedDate = picked);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFFEAF5FF),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                "${selectedDate.day.toString().padLeft(2, '0')}-"
                "${selectedDate.month.toString().padLeft(2, '0')}-"
                "${selectedDate.year}",
                style: const TextStyle(fontSize: 16),
              ),
            ),
            const Icon(Icons.calendar_today_outlined, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildNoteField() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _noteController,
            decoration: const InputDecoration(
              hintText: "Enter your feedback",
              border: OutlineInputBorder(),
            ),
          ),
        ),
        const SizedBox(width: 8),
        IconButton(
          icon: Icon(_isRecording ? Icons.stop : Icons.mic),
          color: Colors.blue,
          onPressed: () => _isRecording ? _stopRecording() : _startRecording(),
        ),
        IconButton(
          icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow),
          color: Colors.green,
          onPressed:
              (_audioPath != null && _recordSaved) ? _playPauseAudio : null,
        ),
      ],
    );
  }

  Widget _buildRecordingIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: const BoxDecoration(
            color: Colors.red,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          "Recording... ${_recordDuration.inSeconds}s",
          style: const TextStyle(color: Colors.red),
        ),
      ],
    );
  }

  Widget _buildRecordSavedIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        Icon(Icons.check_circle, color: Colors.green),
        SizedBox(width: 8),
        Text("Recording saved ✅", style: TextStyle(color: Colors.green)),
      ],
    );
  }

  Widget _buildButtons(BuildContext context, ViolationViewModel vm) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: vm.isLoading ? null : () => Navigator.of(context).pop(),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey.shade400,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text("Back"),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ElevatedButton(
            onPressed:
                (vm.isLoading || !_recordSaved)
                    ? null
                    : () async {
                      if (_audioPath == null) return;

                      await vm.submit(
                        mahasiswaId: widget.idMahasiswa,
                        feedbackFile: File(_audioPath!),
                        notes: _noteController.text,
                        recorderDate: selectedDate,
                      );

                      if (vm.isSuccess && mounted) {
                        Navigator.of(context).pop(true);
                      }
                    },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue.shade800,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child:
                vm.isLoading
                    ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                    : const Text("Submit"),
          ),
        ),
      ],
    );
  }

  Future<void> _startRecording() async {
    try {
      final hasPermission = await _recorder.hasPermission();
      if (!hasPermission) return;

      final dir = await getTemporaryDirectory();
      // SIMPAN SEBAGAI WAV (bukan MP3)
      final path =
          '${dir.path}/feedback_${DateTime.now().millisecondsSinceEpoch}.wav';

      await _recorder.start(
        const RecordConfig(
          encoder: AudioEncoder.wav, // <-- WAV agar diterima server
          sampleRate: 44100,
          // bitRate tidak perlu untuk WAV (PCM)
        ),
        path: path,
      );
      setState(() {
        _isRecording = true;
        _audioPath = path;
        _recordDuration = Duration.zero;
        _recordSaved = false;
      });

      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        setState(() => _recordDuration += const Duration(seconds: 1));
      });
    } catch (e) {
      debugPrint("Error starting recording: $e");
    }
  }

  Future<void> _stopRecording() async {
    try {
      final path = await _recorder.stop();
      _timer?.cancel();
      setState(() {
        _isRecording = false;
        if (path != null) _audioPath = path;
        _recordSaved = true;
      });
    } catch (e) {
      debugPrint("Error stopping recording: $e");
    }
  }

  Future<void> _playPauseAudio() async {
    if (_audioPath == null) return;
    try {
      if (!_isPlaying) {
        await _audioPlayer.setFilePath(_audioPath!);
        await _audioPlayer.play();
        setState(() => _isPlaying = true);

        _playerSub?.cancel();
        _playerSub = _audioPlayer.playerStateStream.listen((state) {
          if (state.processingState == ProcessingState.completed) {
            setState(() => _isPlaying = false);
          }
        });
      } else {
        await _audioPlayer.pause();
        setState(() => _isPlaying = false);
      }
    } catch (e) {
      debugPrint("Error playing audio: $e");
    }
  }
}
*/
