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

  @override
  void dispose() {
    _timer?.cancel();
    _audioPlayer.dispose();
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
      final path =
          '${dir.path}/feedback_${DateTime.now().millisecondsSinceEpoch}.mp3';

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

        _audioPlayer.playerStateStream.listen((state) {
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

// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:just_audio/just_audio.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:record/record.dart';
// import 'package:provider/provider.dart';
// import '../viewModel/violation_dialog_viewmodel.dart';

// class ViolationDialogFinal extends StatefulWidget {
//   final String idMahasiswa;
//   const ViolationDialogFinal({super.key, required this.idMahasiswa});

//   @override
//   State<ViolationDialogFinal> createState() => _ViolationDialogFinalState();
// }

// class _ViolationDialogFinalState extends State<ViolationDialogFinal> {
//   final TextEditingController _noteController = TextEditingController();
//   DateTime selectedDate = DateTime.now();

//   final AudioRecorder _recorder = AudioRecorder();
//   final AudioPlayer _audioPlayer = AudioPlayer();

//   bool _isRecording = false;
//   bool _isPlaying = false;
//   bool _recordSaved = false;
//   String? _audioPath;
//   Duration _recordDuration = Duration.zero;
//   Timer? _timer;

//   @override
//   void dispose() {
//     _timer?.cancel();
//     _audioPlayer.dispose();
//     _noteController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(
//       create: (_) => ViolationViewModel(),
//       child: Consumer<ViolationDialogViewModel>(
//         builder: (context, vm, _) {
//           return AlertDialog(
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(20),
//             ),
//             contentPadding: const EdgeInsets.all(20),
//             content: SingleChildScrollView(
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   const Text(
//                     'Ethical Violation',
//                     style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//                   ),
//                   const SizedBox(height: 16),
//                   _buildDatePicker(),
//                   const SizedBox(height: 16),
//                   _buildNoteField(),
//                   if (_isRecording) const SizedBox(height: 16),
//                   if (_isRecording) _buildRecordingIndicator(),
//                   if (_recordSaved) const SizedBox(height: 16),
//                   if (_recordSaved) _buildRecordSavedIndicator(),
//                   const SizedBox(height: 24),
//                   _buildButtons(context, vm),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildDatePicker() {
//     return GestureDetector(
//       onTap: () async {
//         final picked = await showDatePicker(
//           context: context,
//           initialDate: selectedDate,
//           firstDate: DateTime(2020),
//           lastDate: DateTime(2030),
//         );
//         if (picked != null) setState(() => selectedDate = picked);
//       },
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
//         decoration: BoxDecoration(
//           color: const Color(0xFFEAF5FF),
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(color: Colors.grey.shade300),
//         ),
//         child: Row(
//           children: [
//             Expanded(
//               child: Text(
//                 "${selectedDate.day.toString().padLeft(2, '0')}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.year}",
//                 style: const TextStyle(fontSize: 16),
//               ),
//             ),
//             const Icon(Icons.calendar_today_outlined, size: 20),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildNoteField() {
//     return Row(
//       children: [
//         Expanded(
//           child: TextField(
//             controller: _noteController,
//             decoration: const InputDecoration(
//               hintText: "Enter your feedback",
//               border: OutlineInputBorder(),
//             ),
//           ),
//         ),
//         const SizedBox(width: 8),
//         IconButton(
//           icon: Icon(_isRecording ? Icons.stop : Icons.mic),
//           color: Colors.blue,
//           onPressed: () => _isRecording ? _stopRecording() : _startRecording(),
//         ),
//         IconButton(
//           icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow),
//           color: Colors.green,
//           onPressed:
//               (_audioPath != null && _recordSaved) ? _playPauseAudio : null,
//         ),
//       ],
//     );
//   }

//   Widget _buildRecordingIndicator() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Container(
//           width: 16,
//           height: 16,
//           decoration: const BoxDecoration(
//             color: Colors.red,
//             shape: BoxShape.circle,
//           ),
//         ),
//         const SizedBox(width: 8),
//         Text(
//           "Recording... ${_recordDuration.inSeconds}s",
//           style: const TextStyle(color: Colors.red),
//         ),
//       ],
//     );
//   }

//   Widget _buildRecordSavedIndicator() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: const [
//         Icon(Icons.check_circle, color: Colors.green),
//         SizedBox(width: 8),
//         Text("Recording saved ✅", style: TextStyle(color: Colors.green)),
//       ],
//     );
//   }

//   Widget _buildButtons(BuildContext context, ViolationDialogViewModel vm) {
//     return Row(
//       children: [
//         Expanded(
//           child: ElevatedButton(
//             onPressed: vm.isLoading ? null : () => Navigator.of(context).pop(),
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.grey.shade400,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//             ),
//             child: const Text("Back"),
//           ),
//         ),
//         const SizedBox(width: 16),
//         Expanded(
//           child: ElevatedButton(
//             onPressed:
//                 (vm.isLoading || !_recordSaved)
//                     ? null
//                     : () async {
//                       final result = await vm.submitViolation(
//                         mahasiswaId: widget.idMahasiswa,
//                         recorderDate: selectedDate,
//                         notes: _noteController.text,
//                         audioPath: _audioPath!,
//                       );
//                       if (result != null && result.status == 200) {
//                         Navigator.of(context).pop();
//                       }
//                     },
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.blue.shade800,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//             ),
//             child:
//                 vm.isLoading
//                     ? const SizedBox(
//                       width: 20,
//                       height: 20,
//                       child: CircularProgressIndicator(
//                         color: Colors.white,
//                         strokeWidth: 2,
//                       ),
//                     )
//                     : const Text("Submit"),
//           ),
//         ),
//       ],
//     );
//   }

//   Future<void> _startRecording() async {
//     try {
//       final hasPermission = await _recorder.hasPermission();
//       if (!hasPermission) return;

//       final dir = await getTemporaryDirectory();
//       final path =
//           '${dir.path}/feedback_${DateTime.now().millisecondsSinceEpoch}.MP3';

//       await _recorder.start(
//         const RecordConfig(
//           encoder: AudioEncoder.aacLc,
//           bitRate: 128000,
//           sampleRate: 44100,
//         ),
//         path: path,
//       );
//       setState(() {
//         _isRecording = true;
//         _audioPath = path;
//         _recordDuration = Duration.zero;
//         _recordSaved = false;
//       });

//       _timer = Timer.periodic(const Duration(seconds: 1), (_) {
//         setState(() => _recordDuration += const Duration(seconds: 1));
//       });
//     } catch (e) {
//       debugPrint("Error starting recording: $e");
//     }
//   }

//   Future<void> _stopRecording() async {
//     try {
//       final path = await _recorder.stop();
//       _timer?.cancel();
//       setState(() {
//         _isRecording = false;
//         if (path != null) _audioPath = path;
//         _recordSaved = true;
//       });
//     } catch (e) {
//       debugPrint("Error stopping recording: $e");
//     }
//   }

//   Future<void> _playPauseAudio() async {
//     if (_audioPath == null) return;
//     try {
//       if (!_isPlaying) {
//         await _audioPlayer.setFilePath(_audioPath!);
//         await _audioPlayer.play();
//         setState(() => _isPlaying = true);

//         _audioPlayer.playerStateStream.listen((state) {
//           if (state.processingState == ProcessingState.completed) {
//             setState(() => _isPlaying = false);
//           }
//         });
//       } else {
//         await _audioPlayer.pause();
//         setState(() => _isPlaying = false);
//       }
//     } catch (e) {
//       debugPrint("Error playing audio: $e");
//     }
//   }
// }

// import 'dart:async';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:record/record.dart';
// import 'package:just_audio/just_audio.dart';
// import 'package:provider/provider.dart';
// import 'package:urolog/features/konsulen/ethical_violation/model/violation_request_model.dart';
// import 'package:urolog/features/konsulen/ethical_violation/presentation/viewModel/violation_dialog_viewmodel.dart';

// import 'package:urolog/shared/common_widgets/custom_form_field.dart';

// class ViolationDialogFinal extends StatefulWidget {
//   final String idMahasiswa;
//   const ViolationDialogFinal({super.key, required this.idMahasiswa});

//   @override
//   State<ViolationDialogFinal> createState() => _ViolationDialogFinalState();
// }

// class _ViolationDialogFinalState extends State<ViolationDialogFinal> {
//   final TextEditingController _noteController = TextEditingController();
//   DateTime selectedDate = DateTime.now();

//   final AudioRecorder _recorder = AudioRecorder();
//   final AudioPlayer _audioPlayer = AudioPlayer();

//   bool _isRecording = false;
//   bool _isPlaying = false;
//   bool _recordSaved = false;
//   String? _audioPath;
//   Duration _recordDuration = Duration.zero;
//   Timer? _timer;

//   @override
//   void dispose() {
//     _timer?.cancel();
//     _audioPlayer.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(
//       create: (_) => ViolationDialogViewModel(),
//       child: Consumer<ViolationDialogViewModel>(
//         builder: (context, vm, _) {
//           return AlertDialog(
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(20),
//             ),
//             contentPadding: const EdgeInsets.all(20),
//             content: SingleChildScrollView(
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   const Text(
//                     'Ethical Violation',
//                     style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//                   ),
//                   const SizedBox(height: 20),
//                   _buildDatePicker(),
//                   const SizedBox(height: 20),
//                   _buildNoteField(),
//                   if (_isRecording) const SizedBox(height: 16),
//                   if (_isRecording) _buildRecordingIndicator(),
//                   if (_recordSaved) const SizedBox(height: 16),
//                   if (_recordSaved) _buildRecordSavedIndicator(),
//                   const SizedBox(height: 24),
//                   _buildButtons(vm),
//                   if (vm.isLoading) const SizedBox(height: 16),
//                   if (vm.isLoading) const LinearProgressIndicator(),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildDatePicker() {
//     return GestureDetector(
//       onTap: () async {
//         final picked = await showDatePicker(
//           context: context,
//           initialDate: selectedDate,
//           firstDate: DateTime(2020),
//           lastDate: DateTime(2030),
//         );
//         if (picked != null) setState(() => selectedDate = picked);
//       },
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
//         decoration: BoxDecoration(
//           color: const Color(0xFFEAF5FF),
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(color: Colors.grey.shade300),
//         ),
//         child: Row(
//           children: [
//             Expanded(
//               child: Text(
//                 "${selectedDate.day.toString().padLeft(2, '0')}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.year}",
//                 style: const TextStyle(fontSize: 16),
//               ),
//             ),
//             const Icon(Icons.calendar_today_outlined, size: 20),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildNoteField() {
//     return Row(
//       children: [
//         Expanded(
//           child: CustomFormField(
//             controller: _noteController,
//             hintText: "Enter your feedback here",
//             onChanged: (_) {},
//           ),
//         ),
//         const SizedBox(width: 8),
//         IconButton(
//           icon: Icon(_isRecording ? Icons.stop : Icons.mic),
//           color: Colors.blue,
//           onPressed: () => _isRecording ? _stopRecording() : _startRecording(),
//         ),
//         IconButton(
//           icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow),
//           color: Colors.green,
//           onPressed:
//               (_audioPath != null && _recordSaved) ? _playPauseAudio : null,
//         ),
//       ],
//     );
//   }

//   Widget _buildRecordingIndicator() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Container(
//           width: 16,
//           height: 16,
//           decoration: const BoxDecoration(
//             color: Colors.red,
//             shape: BoxShape.circle,
//           ),
//         ),
//         const SizedBox(width: 8),
//         Text(
//           "Recording... ${_recordDuration.inSeconds}s",
//           style: const TextStyle(color: Colors.red),
//         ),
//       ],
//     );
//   }

//   Widget _buildRecordSavedIndicator() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: const [
//         Icon(Icons.check_circle, color: Colors.green),
//         SizedBox(width: 8),
//         Text("Recording saved ✅", style: TextStyle(color: Colors.green)),
//       ],
//     );
//   }

//   Widget _buildButtons(ViolationDialogViewModel vm) {
//     return Row(
//       children: [
//         Expanded(
//           child: ElevatedButton(
//             onPressed: () => Navigator.of(context).pop(),
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.grey.shade400,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//             ),
//             child: const Text("Back"),
//           ),
//         ),
//         const SizedBox(width: 16),
//         Expanded(
//           child: ElevatedButton(
//             onPressed: () async {
//               if (_audioPath == null) return;

//               final request = ViolationRequestModel(
//                 mahasiswaId: widget.idMahasiswa,
//                 recorderDate: selectedDate.toIso8601String(),
//                 feedbackFile: File(_audioPath!),
//                 notes: _noteController.text,
//               );

//               await vm.submitViolation(request);
//               Navigator.of(context).pop();
//             },
//             style: ElevatedButton.styleFrom(
//               backgroundColor: const Color(0xFF003366),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//             ),
//             child: const Text("Submit"),
//           ),
//         ),
//       ],
//     );
//   }

//   Future<void> _startRecording() async {
//     final hasPermission = await _recorder.hasPermission();
//     if (!hasPermission) return;

//     final dir = await getTemporaryDirectory();
//     final path =
//         '${dir.path}/feedback_${DateTime.now().millisecondsSinceEpoch}.m4a';

//     await _recorder.start(
//       const RecordConfig(
//         encoder: AudioEncoder.aacLc,
//         bitRate: 128000,
//         sampleRate: 44100,
//       ),
//       path: path,
//     );
//     setState(() {
//       _isRecording = true;
//       _audioPath = path;
//       _recordDuration = Duration.zero;
//       _recordSaved = false;
//     });

//     _timer = Timer.periodic(const Duration(seconds: 1), (_) {
//       setState(() => _recordDuration += const Duration(seconds: 1));
//     });
//   }

//   Future<void> _stopRecording() async {
//     final path = await _recorder.stop();
//     _timer?.cancel();
//     setState(() {
//       _isRecording = false;
//       if (path != null) _audioPath = path;
//       _recordSaved = true;
//     });
//   }

//   Future<void> _playPauseAudio() async {
//     if (_audioPath == null) return;

//     if (!_isPlaying) {
//       await _audioPlayer.setFilePath(_audioPath!);
//       await _audioPlayer.play();
//       setState(() => _isPlaying = true);
//       _audioPlayer.playerStateStream.listen((state) {
//         if (state.processingState == ProcessingState.completed) {
//           setState(() => _isPlaying = false);
//         }
//       });
//     } else {
//       await _audioPlayer.pause();
//       setState(() => _isPlaying = false);
//     }
//   }
// }

// import 'dart:async';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:just_audio/just_audio.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:record/record.dart';
// import 'package:urolog/shared/common_widgets/custom_form_field.dart';

// class ViolationDialogFinal extends StatefulWidget {
//   final String idMahasiswa;
//   const ViolationDialogFinal({super.key, required this.idMahasiswa});

//   @override
//   State<ViolationDialogFinal> createState() => _ViolationDialogFinalState();
// }

// class _ViolationDialogFinalState extends State<ViolationDialogFinal> {
//   final TextEditingController _noteController = TextEditingController();
//   DateTime selectedDate = DateTime.now();

//   final AudioRecorder _recorder = AudioRecorder();
//   final AudioPlayer _audioPlayer = AudioPlayer();

//   bool _isRecording = false;
//   bool _isPlaying = false;
//   bool _recordSaved = false;

//   String? _audioPath;
//   Duration _recordDuration = Duration.zero;
//   Timer? _timer;

//   @override
//   void dispose() {
//     _timer?.cancel();
//     _audioPlayer.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//       contentPadding: const EdgeInsets.all(20),
//       content: SingleChildScrollView(
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             const Text(
//               'Ethical Violation',
//               style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//             ),
//             const SizedBox(height: 20),
//             _buildDatePicker(),
//             const SizedBox(height: 20),
//             _buildNoteField(),
//             if (_isRecording) const SizedBox(height: 16),
//             if (_isRecording) _buildRecordingIndicator(),
//             if (_recordSaved) const SizedBox(height: 16),
//             if (_recordSaved) _buildRecordSavedIndicator(),
//             const SizedBox(height: 24),
//             _buildButtons(context),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildDatePicker() {
//     return GestureDetector(
//       onTap: () async {
//         final picked = await showDatePicker(
//           context: context,
//           initialDate: selectedDate,
//           firstDate: DateTime(2020),
//           lastDate: DateTime(2030),
//         );
//         if (picked != null) setState(() => selectedDate = picked);
//       },
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
//         decoration: BoxDecoration(
//           color: const Color(0xFFEAF5FF),
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(color: Colors.grey.shade300),
//         ),
//         child: Row(
//           children: [
//             Expanded(
//               child: Text(
//                 "${selectedDate.day.toString().padLeft(2, '0')}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.year}",
//                 style: const TextStyle(fontSize: 16),
//               ),
//             ),
//             const Icon(Icons.calendar_today_outlined, size: 20),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildNoteField() {
//     return Row(
//       children: [
//         Expanded(
//           child: CustomFormField(
//             controller: _noteController,
//             hintText: "Enter your feedback here",
//             onChanged: (_) {},
//           ),
//         ),
//         const SizedBox(width: 8),
//         // ICON RECORD
//         IconButton(
//           icon: Icon(_isRecording ? Icons.stop : Icons.mic),
//           color: Colors.blue,
//           onPressed: () => _isRecording ? _stopRecording() : _startRecording(),
//         ),
//         // ICON PLAY
//         IconButton(
//           icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow),
//           color: Colors.green,
//           onPressed:
//               (_audioPath != null && _recordSaved) ? _playPauseAudio : null,
//         ),
//       ],
//     );
//   }

//   Widget _buildRecordingIndicator() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Container(
//           width: 16,
//           height: 16,
//           decoration: const BoxDecoration(
//             color: Colors.red,
//             shape: BoxShape.circle,
//           ),
//         ),
//         const SizedBox(width: 8),
//         Text(
//           "Recording... ${_recordDuration.inSeconds}s",
//           style: const TextStyle(color: Colors.red),
//         ),
//       ],
//     );
//   }

//   Widget _buildRecordSavedIndicator() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: const [
//         Icon(Icons.check_circle, color: Colors.green),
//         SizedBox(width: 8),
//         Text("Recording saved ✅", style: TextStyle(color: Colors.green)),
//       ],
//     );
//   }

//   Widget _buildButtons(BuildContext context) {
//     return Row(
//       children: [
//         Expanded(
//           child: ElevatedButton(
//             onPressed: () => Navigator.of(context).pop(),
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.grey.shade400,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//             ),
//             child: const Text("Back"),
//           ),
//         ),
//         const SizedBox(width: 16),
//         Expanded(
//           child: ElevatedButton(
//             onPressed: () {
//               final fileName =
//                   _audioPath != null ? _audioPath!.split('/').last : 'No file';
//               print('===== SUBMIT LOG =====');
//               print('Mahasiswa ID:${widget.idMahasiswa}');
//               print('Recorder Date: $selectedDate');
//               print('Feedback (File Path): $_audioPath');
//               print('Feedback (File Name): $fileName');
//               print('Notes: ${_noteController.text}');
//               print('=======================');

//               Navigator.pop(context);
//             },
//             style: ElevatedButton.styleFrom(
//               backgroundColor: const Color(0xFF003366),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//             ),
//             child: const Text("Submit"),
//           ),
//         ),
//       ],
//     );
//   }

//   Future<void> _startRecording() async {
//     try {
//       final hasPermission = await _recorder.hasPermission();
//       if (!hasPermission) return;

//       final dir = await getTemporaryDirectory();
//       final path =
//           '${dir.path}/feedback_${DateTime.now().millisecondsSinceEpoch}.m4a';

//       await _recorder.start(
//         const RecordConfig(
//           encoder: AudioEncoder.aacLc,
//           bitRate: 128000,
//           sampleRate: 44100,
//         ),
//         path: path,
//       );

//       setState(() {
//         _isRecording = true;
//         _audioPath = path;
//         _recordDuration = Duration.zero;
//         _recordSaved = false;
//       });

//       print("Recording started. File path: $_audioPath");

//       _timer = Timer.periodic(const Duration(seconds: 1), (_) {
//         setState(() {
//           _recordDuration += const Duration(seconds: 1);
//         });
//       });
//     } catch (e) {
//       debugPrint('Error starting recording: $e');
//     }
//   }

//   Future<void> _stopRecording() async {
//     try {
//       final path = await _recorder.stop();
//       _timer?.cancel();
//       setState(() {
//         _isRecording = false;
//         if (path != null) _audioPath = path;
//         _recordSaved = true;
//       });
//       print("Recording stopped. File path: $_audioPath");
//     } catch (e) {
//       debugPrint('Error stopping recording: $e');
//     }
//   }

//   Future<void> _playPauseAudio() async {
//     if (_audioPath == null) return;

//     try {
//       if (!_isPlaying) {
//         await _audioPlayer.setFilePath(_audioPath!);
//         await _audioPlayer.play();
//         setState(() => _isPlaying = true);

//         _audioPlayer.playerStateStream.listen((state) {
//           if (state.processingState == ProcessingState.completed) {
//             setState(() => _isPlaying = false);
//           }
//         });
//         print("Playing audio: $_audioPath");
//       } else {
//         await _audioPlayer.pause();
//         setState(() => _isPlaying = false);
//       }
//     } catch (e) {
//       debugPrint('Error playing audio: $e');
//     }
//   }
// }
// import 'dart:async';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:just_audio/just_audio.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:record/record.dart';
// import 'package:urolog/shared/common_widgets/custom_form_field.dart';

// class ViolationDialogFinal extends StatefulWidget {
//   final String idMahasiswa;
//   const ViolationDialogFinal({super.key, required this.idMahasiswa});

//   @override
//   State<ViolationDialogFinal> createState() => _ViolationDialogFinalState();
// }

// class _ViolationDialogFinalState extends State<ViolationDialogFinal> {
//   final TextEditingController _noteController = TextEditingController();
//   DateTime selectedDate = DateTime.now();

//   final AudioRecorder _recorder = AudioRecorder();
//   final AudioPlayer _audioPlayer = AudioPlayer();

//   bool _isRecording = false;
//   String? _audioPath;
//   Duration _recordDuration = Duration.zero;
//   Timer? _timer;

//   @override
//   void dispose() {
//     _timer?.cancel();
//     _audioPlayer.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//       contentPadding: const EdgeInsets.all(20),
//       content: SingleChildScrollView(
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             const Text(
//               'Ethical Violation',
//               style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//             ),
//             const SizedBox(height: 20),
//             _buildDatePicker(),
//             const SizedBox(height: 20),
//             _buildNoteField(),
//             if (_isRecording) const SizedBox(height: 16),
//             if (_isRecording) _buildRecordingIndicator(),
//             const SizedBox(height: 24),
//             _buildButtons(context),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildDatePicker() {
//     return GestureDetector(
//       onTap: () async {
//         final picked = await showDatePicker(
//           context: context,
//           initialDate: selectedDate,
//           firstDate: DateTime(2020),
//           lastDate: DateTime(2030),
//         );
//         if (picked != null) setState(() => selectedDate = picked);
//       },
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
//         decoration: BoxDecoration(
//           color: const Color(0xFFEAF5FF),
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(color: Colors.grey.shade300),
//         ),
//         child: Row(
//           children: [
//             Expanded(
//               child: Text(
//                 "${selectedDate.day.toString().padLeft(2, '0')}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.year}",
//                 style: const TextStyle(fontSize: 16),
//               ),
//             ),
//             const Icon(Icons.calendar_today_outlined, size: 20),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildNoteField() {
//     return Row(
//       children: [
//         Expanded(
//           child: CustomFormField(
//             controller: _noteController,
//             hintText: "Enter your feedback here",
//             onChanged: (_) {},
//           ),
//         ),
//         const SizedBox(width: 8),
//         // ICON RECORD
//         IconButton(
//           icon: Icon(_isRecording ? Icons.stop : Icons.mic),
//           color: Colors.blue,
//           onPressed: () => _isRecording ? _stopRecording() : _startRecording(),
//         ),
//         // ICON PLAY
//         IconButton(
//           icon: const Icon(Icons.play_arrow),
//           color: Colors.green,
//           onPressed: _audioPath != null ? _playAudio : null,
//         ),
//       ],
//     );
//   }

//   Widget _buildRecordingIndicator() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Container(
//           width: 16,
//           height: 16,
//           decoration: const BoxDecoration(
//             color: Colors.red,
//             shape: BoxShape.circle,
//           ),
//         ),
//         const SizedBox(width: 8),
//         Text(
//           "Recording... ${_recordDuration.inSeconds}s",
//           style: const TextStyle(color: Colors.red),
//         ),
//       ],
//     );
//   }

//   Widget _buildButtons(BuildContext context) {
//     return Row(
//       children: [
//         Expanded(
//           child: ElevatedButton(
//             onPressed: () => Navigator.of(context).pop(),
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.grey.shade400,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//             ),
//             child: const Text("Back"),
//           ),
//         ),
//         const SizedBox(width: 16),
//         Expanded(
//           child: ElevatedButton(
//             onPressed: () {
//               print('Date: $selectedDate');
//               print('Note: ${_noteController.text}');
//               print('Audio Path: $_audioPath'); // log file path
//               Navigator.pop(context);
//             },
//             style: ElevatedButton.styleFrom(
//               backgroundColor: const Color(0xFF003366),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//             ),
//             child: const Text("Submit"),
//           ),
//         ),
//       ],
//     );
//   }

//   Future<void> _startRecording() async {
//     try {
//       final hasPermission = await _recorder.hasPermission();
//       if (!hasPermission) return;

//       final dir = await getTemporaryDirectory();
//       final path =
//           '${dir.path}/feedback_${DateTime.now().millisecondsSinceEpoch}.m4a';

//       await _recorder.start(
//         const RecordConfig(
//           encoder: AudioEncoder.aacLc,
//           bitRate: 128000,
//           sampleRate: 44100,
//         ),
//         path: path,
//       );

//       setState(() {
//         _isRecording = true;
//         _audioPath = path;
//         _recordDuration = Duration.zero;
//       });

//       print("Recording started. File path: $_audioPath");

//       _timer = Timer.periodic(const Duration(seconds: 1), (_) {
//         setState(() {
//           _recordDuration += const Duration(seconds: 1);
//         });
//       });
//     } catch (e) {
//       debugPrint('Error starting recording: $e');
//     }
//   }

//   Future<void> _stopRecording() async {
//     try {
//       final path = await _recorder.stop();
//       _timer?.cancel();
//       setState(() => _isRecording = false);
//       if (path != null) _audioPath = path;
//       print("Recording stopped. File path: $_audioPath");
//     } catch (e) {
//       debugPrint('Error stopping recording: $e');
//     }
//   }

//   Future<void> _playAudio() async {
//     if (_audioPath != null && File(_audioPath!).existsSync()) {
//       try {
//         await _audioPlayer.setFilePath(_audioPath!);
//         await _audioPlayer.play();
//         print("Playing audio: $_audioPath");
//       } catch (e) {
//         debugPrint('Error playing audio: $e');
//       }
//     } else {
//       print("Audio file tidak ditemukan!");
//     }
//   }
// }

// import 'dart:async';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:just_audio/just_audio.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:record/record.dart';
// import 'package:urolog/shared/common_widgets/custom_form_field.dart';

// class ViolationDialogAdvanced extends StatefulWidget {
//   final String idMahasiswa;
//   const ViolationDialogAdvanced({super.key, required this.idMahasiswa});

//   @override
//   State<ViolationDialogAdvanced> createState() =>
//       _ViolationDialogAdvancedState();
// }

// class _ViolationDialogAdvancedState extends State<ViolationDialogAdvanced>
//     with SingleTickerProviderStateMixin {
//   final TextEditingController _noteController = TextEditingController();
//   DateTime selectedDate = DateTime.now();

//   final AudioRecorder _recorder = AudioRecorder();
//   final AudioPlayer _audioPlayer = AudioPlayer();

//   bool _isRecording = false;
//   String? _audioPath;
//   Duration _recordDuration = Duration.zero;
//   Timer? _timer;
//   double _currentDbLevel = 0.0;

//   late AnimationController _animationController;

//   @override
//   void initState() {
//     super.initState();

//     // Inisialisasi AnimationController untuk indikator recording
//     _animationController = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 1),
//     )..repeat(reverse: true);
//   }

//   @override
//   void dispose() {
//     _animationController.dispose();
//     _timer?.cancel();
//     _audioPlayer.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//       contentPadding: const EdgeInsets.all(20),
//       content: SingleChildScrollView(
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             const Text(
//               'Ethical Violation',
//               style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//             ),
//             const SizedBox(height: 20),
//             _buildDatePicker(),
//             const SizedBox(height: 20),
//             _buildNoteField(),
//             const SizedBox(height: 16),
//             if (_isRecording) _buildRecordingIndicator(),
//             const SizedBox(height: 24),
//             _buildButtons(context),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildDatePicker() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'Select Date',
//           style: TextStyle(fontWeight: FontWeight.w500),
//         ),
//         const SizedBox(height: 8),
//         GestureDetector(
//           onTap: () async {
//             final picked = await showDatePicker(
//               context: context,
//               initialDate: selectedDate,
//               firstDate: DateTime(2020),
//               lastDate: DateTime(2030),
//             );
//             if (picked != null) setState(() => selectedDate = picked);
//           },
//           child: Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
//             decoration: BoxDecoration(
//               color: const Color(0xFFEAF5FF),
//               borderRadius: BorderRadius.circular(12),
//               border: Border.all(color: Colors.grey.shade300),
//             ),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: Text(
//                     "${selectedDate.day.toString().padLeft(2, '0')}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.year}",
//                     style: const TextStyle(fontSize: 16),
//                   ),
//                 ),
//                 const Icon(Icons.calendar_today_outlined, size: 20),
//               ],
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildNoteField() {
//     return Row(
//       children: [
//         Expanded(
//           child: CustomFormField(
//             controller: _noteController,
//             hintText: "Enter your feedback here",
//             onChanged: (_) {},
//           ),
//         ),
//         const SizedBox(width: 8),
//         // ICON RECORD
//         IconButton(
//           icon: Icon(_isRecording ? Icons.stop : Icons.mic),
//           color: Colors.blue,
//           iconSize: 30,
//           onPressed: () => _isRecording ? _stopRecording() : _startRecording(),
//         ),
//         // ICON PLAY
//         IconButton(
//           icon: const Icon(Icons.play_arrow),
//           color: Colors.green,
//           iconSize: 30,
//           onPressed: _audioPath != null ? _playAudio : null,
//         ),
//       ],
//     );
//   }

//   Widget _buildRecordingIndicator() {
//     return Column(
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             AnimatedBuilder(
//               animation: _animationController,
//               builder: (context, child) {
//                 return Container(
//                   width:
//                       16 + (_animationController.value * _currentDbLevel * 20),
//                   height:
//                       16 + (_animationController.value * _currentDbLevel * 20),
//                   decoration: const BoxDecoration(
//                     color: Colors.red,
//                     shape: BoxShape.circle,
//                   ),
//                 );
//               },
//             ),
//             const SizedBox(width: 8),
//             Text(
//               "Recording... ${_formatDuration(_recordDuration)}",
//               style: const TextStyle(color: Colors.red),
//             ),
//           ],
//         ),
//         const SizedBox(height: 8),
//         LinearProgressIndicator(
//           value: _currentDbLevel / 120,
//           minHeight: 5,
//           color: Colors.red,
//           backgroundColor: Colors.red.withOpacity(0.2),
//         ),
//       ],
//     );
//   }

//   Widget _buildButtons(BuildContext context) {
//     return Row(
//       children: [
//         Expanded(
//           child: ElevatedButton(
//             onPressed: () => Navigator.of(context).pop(),
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.grey.shade400,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//             ),
//             child: const Text("Back"),
//           ),
//         ),
//         const SizedBox(width: 16),
//         Expanded(
//           child: ElevatedButton(
//             onPressed: () {
//               print('Date: $selectedDate');
//               print('Note: ${_noteController.text}');
//               print('Audio Path: $_audioPath'); // log file path
//               Navigator.pop(context);
//             },
//             style: ElevatedButton.styleFrom(
//               backgroundColor: const Color(0xFF003366),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//             ),
//             child: const Text("Submit"),
//           ),
//         ),
//       ],
//     );
//   }

//   String _formatDuration(Duration duration) {
//     final minutes = duration.inMinutes.toString().padLeft(2, '0');
//     final seconds = (duration.inSeconds % 60).toString().padLeft(2, '0');
//     return "$minutes:$seconds";
//   }

//   Future<void> _startRecording() async {
//     try {
//       final hasPermission = await _recorder.hasPermission();
//       if (hasPermission) {
//         final dir = await getTemporaryDirectory();
//         final path =
//             '${dir.path}/feedback_${DateTime.now().millisecondsSinceEpoch}.m4a';

//         // Start recording dengan RecordConfig terbaru
//         await _recorder.start(
//           const RecordConfig(
//             encoder: AudioEncoder.aacLc,
//             bitRate: 128000,
//             sampleRate: 44100,
//           ),
//           path: path, // named parameter
//         );

//         setState(() {
//           _isRecording = true;
//           _audioPath = path;
//           _recordDuration = Duration.zero;
//           _currentDbLevel = 0;
//         });

//         print("Recording started. File path: $_audioPath");

//         // timer untuk durasi & update audio level
//         _timer = Timer.periodic(const Duration(milliseconds: 200), (_) async {
//           final db = await _recorder.getAmplitude(); // audio level
//           setState(() {
//             _recordDuration += const Duration(milliseconds: 200);
//             _currentDbLevel = db?.current ?? 0.0;
//           });
//         });
//       }
//     } catch (e) {
//       debugPrint('Error starting recording: $e');
//     }
//   }

//   Future<void> _stopRecording() async {
//     try {
//       final path = await _recorder.stop();
//       _timer?.cancel();
//       setState(() {
//         _isRecording = false;
//         if (path != null) _audioPath = path;
//       });
//       print("Recording stopped. File path: $_audioPath");
//     } catch (e) {
//       debugPrint('Error stopping recording: $e');
//     }
//   }

//   Future<void> _playAudio() async {
//     if (_audioPath != null && File(_audioPath!).existsSync()) {
//       try {
//         await _audioPlayer.setFilePath(_audioPath!);
//         await _audioPlayer.play();
//         print("Playing audio: $_audioPath");
//       } catch (e) {
//         debugPrint('Error playing audio: $e');
//       }
//     }
//   }
// }

// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:just_audio/just_audio.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:record/record.dart';
// import 'package:urolog/shared/common_widgets/custom_form_field.dart';

// class ViolationDialog extends StatefulWidget {
//   final String idMahasiswa;
//   const ViolationDialog({super.key, required this.idMahasiswa});

//   @override
//   State<ViolationDialog> createState() => _ViolationDialogState();
// }

// class _ViolationDialogState extends State<ViolationDialog>
//     with SingleTickerProviderStateMixin {
//   final TextEditingController _noteController = TextEditingController();
//   DateTime selectedDate = DateTime.now();
//   final AudioRecorder _recorder = AudioRecorder();
//   final AudioPlayer _audioPlayer = AudioPlayer();

//   bool _isRecording = false;
//   String? _audioPath;

//   // Controller untuk animasi indikator recording
//   late AnimationController _animationController;

//   @override
//   void initState() {
//     super.initState();
//     _animationController = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 1),
//     )..repeat(reverse: true);
//   }

//   @override
//   void dispose() {
//     _animationController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//       contentPadding: const EdgeInsets.all(20),
//       content: SingleChildScrollView(
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             const Text(
//               'Ethical Violation',
//               style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//             ),
//             const SizedBox(height: 20),
//             _buildDatePicker(),
//             const SizedBox(height: 20),
//             _buildNoteField(),
//             const SizedBox(height: 16),
//             if (_isRecording) _buildRecordingIndicator(),
//             const SizedBox(height: 24),
//             _buildButtons(context),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildDatePicker() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'Select Date',
//           style: TextStyle(fontWeight: FontWeight.w500),
//         ),
//         const SizedBox(height: 8),
//         GestureDetector(
//           onTap: () async {
//             final picked = await showDatePicker(
//               context: context,
//               initialDate: selectedDate,
//               firstDate: DateTime(2020),
//               lastDate: DateTime(2030),
//             );
//             if (picked != null) setState(() => selectedDate = picked);
//           },
//           child: Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
//             decoration: BoxDecoration(
//               color: const Color(0xFFEAF5FF),
//               borderRadius: BorderRadius.circular(12),
//               border: Border.all(color: Colors.grey.shade300),
//             ),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: Text(
//                     "${selectedDate.day.toString().padLeft(2, '0')}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.year}",
//                     style: const TextStyle(fontSize: 16),
//                   ),
//                 ),
//                 const Icon(Icons.calendar_today_outlined, size: 20),
//               ],
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildNoteField() {
//     return Row(
//       children: [
//         Expanded(
//           child: CustomFormField(
//             controller: _noteController,
//             hintText: "Enter your feedback here",
//             onChanged: (_) {},
//           ),
//         ),
//         const SizedBox(width: 8),
//         // ICON RECORD
//         IconButton(
//           icon: Icon(_isRecording ? Icons.stop : Icons.mic),
//           color: Colors.blue,
//           iconSize: 30,
//           onPressed: () => _isRecording ? _stopRecording() : _startRecording(),
//         ),
//         // ICON PLAY
//         IconButton(
//           icon: const Icon(Icons.play_arrow),
//           color: Colors.green,
//           iconSize: 30,
//           onPressed: _audioPath != null ? _playAudio : null,
//         ),
//       ],
//     );
//   }

//   Widget _buildRecordingIndicator() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         AnimatedBuilder(
//           animation: _animationController,
//           builder: (context, child) {
//             return Container(
//               width: 16 + (_animationController.value * 8),
//               height: 16 + (_animationController.value * 8),
//               decoration: BoxDecoration(
//                 color: Colors.red,
//                 shape: BoxShape.circle,
//               ),
//             );
//           },
//         ),
//         const SizedBox(width: 8),
//         const Text("Recording...", style: TextStyle(color: Colors.red)),
//       ],
//     );
//   }

//   Widget _buildButtons(BuildContext context) {
//     return Row(
//       children: [
//         Expanded(
//           child: ElevatedButton(
//             onPressed: () => Navigator.of(context).pop(),
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.grey.shade400,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//             ),
//             child: const Text("Back"),
//           ),
//         ),
//         const SizedBox(width: 16),
//         Expanded(
//           child: ElevatedButton(
//             onPressed: () {
//               print('Date: $selectedDate');
//               print('Note: ${_noteController.text}');
//               print('Audio Path: $_audioPath'); // <-- LOG AUDIO PATH
//               Navigator.pop(context);
//             },
//             style: ElevatedButton.styleFrom(
//               backgroundColor: const Color(0xFF003366),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//             ),
//             child: const Text("Submit"),
//           ),
//         ),
//       ],
//     );
//   }

//   Future<void> _stopRecording() async {
//     try {
//       final path = await _recorder.stop();
//       setState(() {
//         _isRecording = false;
//         if (path != null) _audioPath = path;
//       });
//       print("Recording stopped. File path: $_audioPath"); // <-- PRINT LOG
//     } catch (e) {
//       debugPrint('Error stopping recording: $e');
//     }
//   }

//   Future<void> _playAudio() async {
//     if (_audioPath != null && File(_audioPath!).existsSync()) {
//       try {
//         await _audioPlayer.setFilePath(_audioPath!);
//         await _audioPlayer.play();
//       } catch (e) {
//         debugPrint('Error playing audio: $e');
//       }
//     }
//   }

//   Future<void> _startRecording() async {
//     try {
//       final hasPermission = await _recorder.hasPermission();
//       if (hasPermission) {
//         final dir = await getTemporaryDirectory();
//         final path =
//             '${dir.path}/feedback_${DateTime.now().millisecondsSinceEpoch}.m4a';
//         // await _recorder.start(path: path);
//         setState(() {
//           _isRecording = true;
//           _audioPath = path;
//         });
//         print("Recording started. File path: $_audioPath"); // <-- PRINT LOG
//       }
//     } catch (e) {
//       debugPrint('Error starting recording: $e');
//     }
//   }
// }

//   Future<void> _startRecording() async {
//     try {
//       final hasPermission = await _recorder.hasPermission();
//       if (hasPermission) {
//         final dir = await getTemporaryDirectory();
//         final path =
//             '${dir.path}/feedback_${DateTime.now().millisecondsSinceEpoch}.m4a';
//         await _recorder.start(
//           const RecordConfig(
//             encoder: AudioEncoder.aacLc,
//             bitRate: 128000,
//             sampleRate: 44100,
//           ),
//           path: path,
//         );
//         setState(() {
//           _isRecording = true;
//           _audioPath = path;
//         });
//       }
//     } catch (e) {
//       debugPrint('Error starting recording: $e');
//     }
//   }

// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:just_audio/just_audio.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:record/record.dart';
// import 'package:urolog/shared/common_widgets/custom_form_field.dart';

// class ViolationDialog extends StatefulWidget {
//   final String idMahasiswa;

//   const ViolationDialog({super.key, required this.idMahasiswa});

//   @override
//   State<ViolationDialog> createState() => _ViolationDialogState();
// }

// class _ViolationDialogState extends State<ViolationDialog> {
//   final TextEditingController _noteController = TextEditingController();
//   DateTime selectedDate = DateTime.now();
//   final AudioRecorder _recorder = AudioRecorder();
//   final AudioPlayer _audioPlayer = AudioPlayer();
//   bool _isRecording = false;
//   String? _audioPath;

//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//       contentPadding: const EdgeInsets.all(20),
//       content: SingleChildScrollView(
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             const Text(
//               'Ethical Violation',
//               style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//             ),
//             const SizedBox(height: 20),
//             _buildDatePicker(),
//             const SizedBox(height: 20),
//             _buildNoteField(),
//             const SizedBox(height: 24),
//             _buildButtons(context),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildDatePicker() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'Select Date',
//           style: TextStyle(fontWeight: FontWeight.w500),
//         ),
//         const SizedBox(height: 8),
//         GestureDetector(
//           onTap: () async {
//             final picked = await showDatePicker(
//               context: context,
//               initialDate: selectedDate,
//               firstDate: DateTime(2020),
//               lastDate: DateTime(2030),
//             );
//             if (picked != null) setState(() => selectedDate = picked);
//           },
//           child: Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
//             decoration: BoxDecoration(
//               color: const Color(0xFFEAF5FF),
//               borderRadius: BorderRadius.circular(12),
//               border: Border.all(color: Colors.grey.shade300),
//             ),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: Text(
//                     "${selectedDate.day.toString().padLeft(2, '0')}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.year}",
//                     style: const TextStyle(fontSize: 16),
//                   ),
//                 ),
//                 const Icon(Icons.calendar_today_outlined, size: 20),
//               ],
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildNoteField() {
//     return Row(
//       children: [
//         Expanded(
//           child: CustomFormField(
//             controller: _noteController,
//             hintText: "Enter your feedback here",
//             onChanged: (_) {},
//           ),
//         ),
//         const SizedBox(width: 8),
//         IconButton(
//           icon: Icon(_isRecording ? Icons.stop : Icons.mic),
//           color: Colors.blue,
//           onPressed: () {
//             if (_isRecording) {
//               _stopRecording();
//             } else {
//               _startRecording();
//             }
//           },
//         ),
//         // IconButton(
//         //   icon: const Icon(Icons.play_arrow),
//         //   color: Colors.green,
//         //   onPressed: _audioPath != null ? _playAudio : null,
//         // ),
//       ],
//     );
//   }

//   Widget _buildButtons(BuildContext context) {
//     return Row(
//       children: [
//         Expanded(
//           child: ElevatedButton(
//             onPressed: () => Navigator.of(context).pop(),
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.grey.shade400,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//             ),
//             child: const Text("Back"),
//           ),
//         ),
//         const SizedBox(width: 16),
//         Expanded(
//           child: ElevatedButton(
//             onPressed: () {
//               print('Date: $selectedDate');
//               print('Note: ${_noteController.text}');
//               Navigator.pop(context);
//             },
//             style: ElevatedButton.styleFrom(
//               backgroundColor: const Color(0xFF003366),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//             ),
//             child: const Text("Submit"),
//           ),
//         ),
//       ],
//     );
//   }

//   Future<void> _stopRecording() async {
//     try {
//       final path = await _recorder.stop();
//       setState(() {
//         _isRecording = false;
//         if (path != null) _audioPath = path;
//       });
//     } catch (e) {
//       debugPrint('Error stopping recording: $e');
//     }
//   }

//   Future<void> _playAudio() async {
//     if (_audioPath != null && File(_audioPath!).existsSync()) {
//       try {
//         await _audioPlayer.setFilePath(_audioPath!);
//         await _audioPlayer.play();
//       } catch (e) {
//         debugPrint('Error playing audio: $e');
//       }
//     }
//   }

//   Future<void> _startRecording() async {
//     try {
//       final hasPermission = await _recorder.hasPermission();
//       if (hasPermission) {
//         final dir = await getTemporaryDirectory();
//         final path =
//             '${dir.path}/feedback_${DateTime.now().millisecondsSinceEpoch}.m4a';
//         await _recorder.start(
//           const RecordConfig(
//             encoder: AudioEncoder.aacLc,
//             bitRate: 128000,
//             sampleRate: 44100,
//           ),
//           path: path,
//         );
//         setState(() {
//           _isRecording = true;
//           _audioPath = path;
//         });
//       }
//     } catch (e) {
//       debugPrint('Error starting recording: $e');
//     }
//   }

//   // Future<void> _startRecording() async {
//   //   try {
//   //     final hasPermission = await _recorder.hasPermission();
//   //     if (hasPermission) {
//   //       final dir = await getTemporaryDirectory();
//   //       final path =
//   //           '${dir.path}/feedback_${DateTime.now().millisecondsSinceEpoch}.m4a';
//   //       await _recorder.start(path: path);
//   //       setState(() {
//   //         _isRecording = true;
//   //         _audioPath = path;
//   //       });
//   //     }
//   //   } catch (e) {
//   //     debugPrint('Error starting recording: $e');
//   //   }
//   // }
// }
