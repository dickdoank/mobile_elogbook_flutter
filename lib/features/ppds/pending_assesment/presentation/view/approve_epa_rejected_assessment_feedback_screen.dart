// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:urolog/app/router/config/route_extention.dart';
// import 'package:urolog/shared/widgets/card_header.dart';
// import 'package:record/record.dart';
// import 'package:just_audio/just_audio.dart';

// import 'package:urolog/shared/widgets/custom_app_bar.dart';

// class ApproveEpaRejectedAssessmentFeedbackScreen extends StatefulWidget {
//   const ApproveEpaRejectedAssessmentFeedbackScreen({super.key});

//   @override
//   State<ApproveEpaRejectedAssessmentFeedbackScreen> createState() =>
//       _ApproveEpaRejectedAssessmentFeedbackScreenBodyState();
// }

// // int _selectedComplexity = 0;

// final entrustmentLevels = [
//   {
//     'label': 'Limited Participation',
//     'value':
//         'Resident has basic knowledge of the clinical knowledge and the procedure, but need full supervision or only allowed to observe.',
//   },
//   {
//     'label': 'Direct Supervision',
//     'value':
//         'Resident requires full supervision and guidance from the instructor to perform the procedure.',
//   },
//   {
//     'label': 'Indirect Supervision',
//     'value':
//         'Resident has gained proficiency but still requires supervision and guidance when needed from the instructor to perform the procedure.',
//   },
//   {
//     'label': 'Practice Ready',
//     'value':
//         'Resident can confidently perform the procedure and has gained proficiency, without needing additional supervision or guidance.',
//   },
//   {
//     'label': 'Can Teach',
//     'value':
//         'Resident can teach and guide their peers on how to perform the procedure.',
//   },
// ];

// // String? _selectedEntrustmentLevel;

// class _ApproveEpaRejectedAssessmentFeedbackScreenBodyState
//     extends State<ApproveEpaRejectedAssessmentFeedbackScreen> {
//   String? _selectedEntrustmentLevel;
//   final AudioRecorder _recorder = AudioRecorder();
//   final AudioPlayer _audioPlayer = AudioPlayer();
//   final bool _isRecording = false;
//   String? _audioPath;

//   @override
//   void dispose() {
//     _audioPlayer.dispose();
//     _recorder.dispose();
//     super.dispose();
//   }

//   // // Future<void> _startRecording() async {
//   // //   try {
//   // //     final hasPermission = await _recorder.hasPermission();
//   // //     if (hasPermission) {
//   // //       final dir = await getTemporaryDirectory();
//   // //       final path =
//   // //           '${dir.path}/feedback_${DateTime.now().millisecondsSinceEpoch}.m4a';
//   // //       await _recorder.start(
//   // //         const RecordConfig(
//   // //           encoder: AudioEncoder.aacLc,
//   // //           bitRate: 128000,
//   // //           sampleRate: 44100,
//   // //         ),
//   // //         path: path,
//   // //       );
//   // //       setState(() {
//   // //         _isRecording = true;
//   // //         _audioPath = path;
//   // //       });
//   // //     }
//   // //   } catch (e) {
//   // //     debugPrint('Error starting recording: $e');
//   // //   }
//   // // }

//   // Future<void> _stopRecording() async {
//   //   try {
//   //     final path = await _recorder.stop();
//   //     setState(() {
//   //       _isRecording = false;
//   //       if (path != null) _audioPath = path;
//   //     });
//   //   } catch (e) {
//   //     debugPrint('Error stopping recording: $e');
//   //   }
//   // }

//   // Future<void> _playAudio() async {
//   //   if (_audioPath != null && File(_audioPath!).existsSync()) {
//   //     try {
//   //       await _audioPlayer.setFilePath(_audioPath!);
//   //       await _audioPlayer.play();
//   //     } catch (e) {
//   //       print('Error playing audio: $e');
//   //     }
//   //   }
//   // }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: CustomAppBar(
//         title: 'Assessment',
//         onBackPressed: () {
//           // Custom back action or fallback to Navigator.pop()
//           Navigator.of(context).pop();
//         },
//       ),

//       body: SingleChildScrollView(
//         child: SafeArea(
//           child: Container(
//             color: Colors.white,
//             child: SingleChildScrollView(
//               padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 0.h),
//               child: Column(
//                 children: [
//                   SizedBox(height: 5.h),
//                   CardHeader(
//                     profileImage: Icons.home,
//                     name: 'Reno Pino Putra',
//                     position: 'PPDS Urologi',
//                     semester: 'Semester 4',
//                     university: 'Universitas Indonesia',
//                     notificationIcon: false,
//                     notificationIconData: Icons.notifications_none,
//                   ),
//                   Card(
//                     color: Color(0xFFFFF6DA),
//                     elevation: 0,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Padding(
//                       padding: EdgeInsets.all(12),
//                       child: Container(
//                         width: double.infinity,
//                         decoration: BoxDecoration(),
//                         child: Column(
//                           mainAxisSize: MainAxisSize.max,
//                           crossAxisAlignment: CrossAxisAlignment.stretch,
//                           children: [
//                             Row(
//                               mainAxisSize: MainAxisSize.max,
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Align(
//                                   alignment: AlignmentDirectional(-1, 0),
//                                   child: Text(
//                                     'Procedure Log',
//                                     style: TextStyle(
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ),
//                                 Align(
//                                   alignment: AlignmentDirectional(1, 0),
//                                   child: OutlinedButton.icon(
//                                     onPressed: () {
//                                       nav.toFilledEpaAssessment();
//                                     },
//                                     icon: const Text(
//                                       'Detail',
//                                       style: TextStyle(
//                                         fontSize: 12,
//                                         fontWeight: FontWeight.w500,
//                                         color: Colors.black,
//                                       ),
//                                     ),
//                                     label: const Icon(
//                                       Icons.arrow_forward_ios,
//                                       size: 12,
//                                     ),
//                                     style: OutlinedButton.styleFrom(
//                                       side: const BorderSide(
//                                         color: Colors.black,
//                                       ),
//                                       shape: RoundedRectangleBorder(
//                                         borderRadius: BorderRadius.circular(24),
//                                       ),
//                                       padding: const EdgeInsets.symmetric(
//                                         horizontal: 16,
//                                         vertical: 0,
//                                       ),
//                                       backgroundColor: Colors.transparent,
//                                       elevation: 0,
//                                       foregroundColor: Colors.black,
//                                       minimumSize: const Size(0, 30),
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             Row(
//                               mainAxisSize: MainAxisSize.max,
//                               mainAxisAlignment: MainAxisAlignment.start,
//                               children: [
//                                 Align(
//                                   alignment: AlignmentDirectional(-1, 0),
//                                   child: Padding(
//                                     padding: EdgeInsetsDirectional.fromSTEB(
//                                       0,
//                                       0,
//                                       107,
//                                       0,
//                                     ),
//                                     child: Text('Date'),
//                                   ),
//                                 ),
//                                 Align(
//                                   alignment: AlignmentDirectional(-1, 0),
//                                   child: Text(
//                                     '20-04-2025',
//                                     style: TextStyle(
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             SizedBox(height: 4),
//                             Row(
//                               mainAxisSize: MainAxisSize.max,
//                               mainAxisAlignment: MainAxisAlignment.start,
//                               children: [
//                                 Align(
//                                   alignment: AlignmentDirectional(-1, 0),
//                                   child: Padding(
//                                     padding: EdgeInsetsDirectional.fromSTEB(
//                                       0,
//                                       0,
//                                       104,
//                                       0,
//                                     ),
//                                     child: Text('Time'),
//                                   ),
//                                 ),
//                                 Align(
//                                   alignment: AlignmentDirectional(-1, 0),
//                                   child: Text(
//                                     '12.02',
//                                     style: TextStyle(
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             SizedBox(height: 4),
//                             Row(
//                               mainAxisSize: MainAxisSize.max,
//                               mainAxisAlignment: MainAxisAlignment.start,
//                               children: [
//                                 Align(
//                                   alignment: AlignmentDirectional(-1, 0),
//                                   child: Padding(
//                                     padding: EdgeInsetsDirectional.fromSTEB(
//                                       0,
//                                       0,
//                                       73,
//                                       0,
//                                     ),
//                                     child: Text('Procedure'),
//                                   ),
//                                 ),
//                                 Align(
//                                   alignment: AlignmentDirectional(-1, 0),
//                                   child: Text(
//                                     'TURP',
//                                     style: TextStyle(
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             SizedBox(height: 4),
//                             Row(
//                               mainAxisSize: MainAxisSize.max,
//                               mainAxisAlignment: MainAxisAlignment.start,
//                               children: [
//                                 Align(
//                                   alignment: AlignmentDirectional(-1, 0),
//                                   child: Padding(
//                                     padding: EdgeInsetsDirectional.fromSTEB(
//                                       0,
//                                       0,
//                                       30,
//                                       0,
//                                     ),
//                                     child: Text('Entrusment Level'),
//                                   ),
//                                 ),
//                                 Align(
//                                   alignment: AlignmentDirectional(-1, 0),
//                                   child: Text(
//                                     'Indirect Supervision',
//                                     style: TextStyle(
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             SizedBox(height: 4),
//                             Row(
//                               mainAxisSize: MainAxisSize.max,
//                               mainAxisAlignment: MainAxisAlignment.start,
//                               children: [
//                                 Align(
//                                   alignment: AlignmentDirectional(-1, 0),
//                                   child: Padding(
//                                     padding: EdgeInsetsDirectional.fromSTEB(
//                                       0,
//                                       0,
//                                       40,
//                                       0,
//                                     ),
//                                     child: Text('Notes'),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             SizedBox(height: 4),
//                             Container(
//                               width: 100,
//                               decoration: BoxDecoration(
//                                 color: Colors.white,
//                                 borderRadius: BorderRadius.circular(16),
//                               ),
//                               child: Padding(
//                                 padding: EdgeInsets.all(10),
//                                 child: Text(
//                                   'During procedure I still have difficulty with hemostasis.',
//                                   textAlign: TextAlign.left,
//                                 ),
//                               ),
//                             ),
//                             SizedBox(height: 4),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(height: 5.h),
//                   Card(
//                     color: Color(0xFFFFF6DA),
//                     elevation: 0,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Padding(
//                       padding: EdgeInsets.all(12),
//                       child: Container(
//                         width: double.infinity,
//                         decoration: BoxDecoration(),
//                         child: Column(
//                           mainAxisSize: MainAxisSize.max,
//                           crossAxisAlignment: CrossAxisAlignment.stretch,
//                           children: [
//                             Row(
//                               mainAxisSize: MainAxisSize.max,
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Align(
//                                   alignment: AlignmentDirectional(-1, 0),
//                                   child: Text(
//                                     'Feedback',
//                                     style: TextStyle(
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ),
//                                 Align(
//                                   alignment: AlignmentDirectional(1, 0),
//                                   child: OutlinedButton.icon(
//                                     onPressed: () {
//                                       nav.toFilledEpaAssessment();
//                                     },
//                                     icon: const Text(
//                                       'Detail',
//                                       style: TextStyle(
//                                         fontSize: 12,
//                                         fontWeight: FontWeight.w500,
//                                         color: Colors.black,
//                                       ),
//                                     ),
//                                     label: const Icon(
//                                       Icons.arrow_forward_ios,
//                                       size: 12,
//                                     ),
//                                     style: OutlinedButton.styleFrom(
//                                       side: const BorderSide(
//                                         color: Colors.black,
//                                       ),
//                                       shape: RoundedRectangleBorder(
//                                         borderRadius: BorderRadius.circular(24),
//                                       ),
//                                       padding: const EdgeInsets.symmetric(
//                                         horizontal: 16,
//                                         vertical: 0,
//                                       ),
//                                       backgroundColor: Colors.transparent,
//                                       elevation: 0,
//                                       foregroundColor: Colors.black,
//                                       minimumSize: const Size(0, 30),
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             Row(
//                               mainAxisSize: MainAxisSize.max,
//                               mainAxisAlignment: MainAxisAlignment.start,
//                               children: [
//                                 Align(
//                                   alignment: AlignmentDirectional(-1, 0),
//                                   child: Padding(
//                                     padding: EdgeInsetsDirectional.fromSTEB(
//                                       0,
//                                       0,
//                                       107,
//                                       0,
//                                     ),
//                                     child: Text('Date'),
//                                   ),
//                                 ),
//                                 Align(
//                                   alignment: AlignmentDirectional(-1, 0),
//                                   child: Text(
//                                     '20-04-2025',
//                                     style: TextStyle(
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             SizedBox(height: 4),
//                             Row(
//                               mainAxisSize: MainAxisSize.max,
//                               mainAxisAlignment: MainAxisAlignment.start,
//                               children: [
//                                 Align(
//                                   alignment: AlignmentDirectional(-1, 0),
//                                   child: Padding(
//                                     padding: EdgeInsetsDirectional.fromSTEB(
//                                       0,
//                                       0,
//                                       104,
//                                       0,
//                                     ),
//                                     child: Text('Time'),
//                                   ),
//                                 ),
//                                 Align(
//                                   alignment: AlignmentDirectional(-1, 0),
//                                   child: Text(
//                                     '12.02',
//                                     style: TextStyle(
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             SizedBox(height: 4),
//                             Row(
//                               mainAxisSize: MainAxisSize.max,
//                               mainAxisAlignment: MainAxisAlignment.start,
//                               children: [
//                                 Align(
//                                   alignment: AlignmentDirectional(-1, 0),
//                                   child: Padding(
//                                     padding: EdgeInsetsDirectional.fromSTEB(
//                                       0,
//                                       0,
//                                       73,
//                                       0,
//                                     ),
//                                     child: Text('Assessed By'),
//                                   ),
//                                 ),
//                                 Align(
//                                   alignment: AlignmentDirectional(-1, 0),
//                                   child: Text(
//                                     'dr. Sanjaya',
//                                     style: TextStyle(
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             SizedBox(height: 4),
//                             Row(
//                               mainAxisSize: MainAxisSize.max,
//                               mainAxisAlignment: MainAxisAlignment.start,
//                               children: [
//                                 Align(
//                                   alignment: AlignmentDirectional(-1, 0),
//                                   child: Padding(
//                                     padding: EdgeInsetsDirectional.fromSTEB(
//                                       0,
//                                       0,
//                                       73,
//                                       0,
//                                     ),
//                                     child: Text('Procedure'),
//                                   ),
//                                 ),
//                                 Align(
//                                   alignment: AlignmentDirectional(-1, 0),
//                                   child: Text(
//                                     'TURP',
//                                     style: TextStyle(
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),

//                             SizedBox(height: 4),
//                             Row(
//                               mainAxisSize: MainAxisSize.max,
//                               mainAxisAlignment: MainAxisAlignment.start,
//                               children: [
//                                 Align(
//                                   alignment: AlignmentDirectional(-1, 0),
//                                   child: Padding(
//                                     padding: EdgeInsetsDirectional.fromSTEB(
//                                       0,
//                                       0,
//                                       40,
//                                       0,
//                                     ),
//                                     child: Text('Notes'),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             SizedBox(height: 4),
//                             Container(
//                               width: 100,
//                               decoration: BoxDecoration(
//                                 color: Colors.white,
//                                 borderRadius: BorderRadius.circular(16),
//                               ),
//                               child: Padding(
//                                 padding: EdgeInsets.all(10),
//                                 child: Text(
//                                   'rejected',
//                                   textAlign: TextAlign.left,
//                                 ),
//                               ),
//                             ),
//                             SizedBox(height: 4),
//                             Card(
//                               elevation: 0,
//                               child: Row(
//                                 crossAxisAlignment: CrossAxisAlignment.center,
//                                 children: [
//                                   // Play/Pause button
//                                   IconButton(
//                                     icon: Icon(
//                                       false
//                                           ? Icons.pause_circle_filled
//                                           : Icons.play_circle_fill,
//                                       color: Colors.blueAccent,
//                                       size: 36,
//                                     ),
//                                     onPressed: () {
//                                       // Toggle play/pause state
//                                     },
//                                   ),
//                                   SizedBox(width: 16),
//                                   // (Optional) Title or description
//                                   // Media length and progress bar
//                                   Column(
//                                     mainAxisSize: MainAxisSize.min,
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       Text(
//                                         "01:23", // Replace with actual media length
//                                         style: TextStyle(
//                                           fontSize: 12,
//                                           color: Colors.black87,
//                                         ),
//                                       ),
//                                       SizedBox(
//                                         width: 200,
//                                         child: LinearProgressIndicator(
//                                           value:
//                                               0.4, // Replace with actual progress
//                                           backgroundColor: Colors.grey.shade200,
//                                           valueColor:
//                                               AlwaysStoppedAnimation<Color>(
//                                                 Colors.blueAccent,
//                                               ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             SizedBox(height: 4),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   // void _showConfirmationDialog() {
//   //   showDialog(
//   //     context: context,
//   //     builder:
//   //         (context) => AlertDialog(
//   //           title: const Text('Confirmation', textAlign: TextAlign.center),
//   //           content: const Text(
//   //             'Are you sure you want to submit?',
//   //             textAlign: TextAlign.center,
//   //           ),
//   //           actionsAlignment:
//   //               MainAxisAlignment.center, // Center the buttons too (optional)
//   //           actions: [
//   //             ElevatedButton(
//   //               style: ElevatedButton.styleFrom(
//   //                 padding: const EdgeInsets.all(10),
//   //                 backgroundColor: const Color(0xFF9E9E9E),
//   //                 foregroundColor: Colors.black,
//   //                 elevation: 0,
//   //                 shape: RoundedRectangleBorder(
//   //                   borderRadius: BorderRadius.circular(50),
//   //                 ),
//   //               ),
//   //               onPressed: () => Navigator.of(context).pop(),
//   //               child: const Text('Cancel'),
//   //             ),
//   //             ElevatedButton(
//   //               style: ElevatedButton.styleFrom(
//   //                 padding: const EdgeInsets.all(10),
//   //                 backgroundColor: const Color(0xFF084287),
//   //                 foregroundColor: Colors.white,
//   //                 elevation: 0,
//   //                 shape: RoundedRectangleBorder(
//   //                   borderRadius: BorderRadius.circular(50),
//   //                 ),
//   //               ),
//   //               onPressed: () {
//   //                 Navigator.of(context).pop();
//   //                 _showSuccessDialog();
//   //               },
//   //               child: const Text('Completed', style: TextStyle(fontSize: 16)),
//   //             ),
//   //           ],
//   //         ),
//   //   );
//   // }

//   // void _showSuccessDialog() {
//   //   showDialog(
//   //     context: context,
//   //     barrierDismissible: false,
//   //     builder:
//   //         (context) => AlertDialog(
//   //           content: Column(
//   //             mainAxisSize: MainAxisSize.min,
//   //             crossAxisAlignment: CrossAxisAlignment.center,
//   //             children: [
//   //               Icon(Icons.check_circle, color: Colors.green, size: 64),
//   //               SizedBox(height: 16),
//   //               Text(
//   //                 'Submission Successful!',
//   //                 style: TextStyle(fontWeight: FontWeight.bold),
//   //               ),
//   //               SizedBox(height: 16),
//   //               Text('Redirecting to home...', style: TextStyle(fontSize: 14)),
//   //             ],
//   //           ),
//   //         ),
//   //   );
//   //   Future.delayed(Duration(seconds: 2), () {
//   //     if (mounted) {
//   //       Navigator.of(context).popUntil((route) => route.isFirst);
//   //     }
//   //   });
//   // }
// }
