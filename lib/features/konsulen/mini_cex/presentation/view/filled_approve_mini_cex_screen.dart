import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view_model/approve_assessment_view_model.dart';
import 'package:urolog/gen/colors.gen.dart';
import 'package:urolog/shared/common_widgets/custom_form_field.dart';
import 'package:urolog/shared/common_widgets/rating_selector.dart';
import 'package:urolog/shared/widgets/card_header.dart';
import 'package:record/record.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

import 'package:urolog/shared/widgets/custom_title_form_text.dart';

class FilledApproveMiniCexScreen extends StatefulWidget {
  const FilledApproveMiniCexScreen();

  @override
  State<FilledApproveMiniCexScreen> createState() =>
      _FilledApproveMiniCexScreenBodyState();
}

int _expandedIndex = -1;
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

final List<Map<String, String>> filledItems = [
  {'grade': 'A', 'value': '85-100', 'description': 'Superior'},
  {'grade': 'A-', 'value': '80-84', 'description': 'Superior'},
  {'grade': 'B+', 'value': '75-79', 'description': 'Good'},
  {'grade': 'B', 'value': '70-74', 'description': 'Good'},
  {'grade': 'B-', 'value': '65-69', 'description': 'Satisfactory'},
  {'grade': 'C', 'value': '60-64', 'description': 'Satisfactory'},
  {'grade': 'D', 'value': '<60', 'description': 'Poor'},
];

// Section titles
final List<String> sections = [
  'History Taking Skills',
  'Physical Examination Skills',
  'Clinical Decision Making',
  'Clinical Judgment',
  'Counseling Skills',
  'Organization/Efficiency',
  'Overall Clinical Competence',
];

// Store selected value for each section
Map<int, int?> selectedIndexMap = {};

class _FilledApproveMiniCexScreenBodyState
    extends State<FilledApproveMiniCexScreen> {
  late List<bool> _expandedPanels; // Track expanded state for each panel
  String? _selectedEntrustmentLevel;
  final AudioRecorder _recorder = AudioRecorder();
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _isRecording = false;
  String? _audioPath;

  @override
  void initState() {
    super.initState();
    _expandedPanels = List.filled(sections.length, false);
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    _recorder.dispose();
    super.dispose();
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
        print('Error playing audio: $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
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
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 0.h),
              child: Column(
                children: [
                  SizedBox(height: 5.h),
                  CardHeader(
                    profileImage: Icons.home,
                    name: 'Reno Pino Putra',
                    position: 'PPDS Urologi',
                    semester: 'Semester 4',
                    university: 'Universitas Indonesia',
                    notificationIcon: false,
                    notificationIconData: Icons.notifications_none,
                  ),
                  Card(
                    color: Color(0xFFFFF6DA),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(12),
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Align(
                                  alignment: AlignmentDirectional(-1, 0),
                                  child: Text(
                                    'Procedure Log',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Align(
                                  alignment: AlignmentDirectional(1, 0),
                                  child: OutlinedButton.icon(
                                    onPressed: () {
                                      nav.toFilledEpaAssessment();
                                    },
                                    icon: const Text(
                                      'Detail',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black,
                                      ),
                                    ),
                                    label: const Icon(
                                      Icons.arrow_forward_ios,
                                      size: 12,
                                    ),
                                    style: OutlinedButton.styleFrom(
                                      side: const BorderSide(
                                        color: Colors.black,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(24),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 0,
                                      ),
                                      backgroundColor: Colors.transparent,
                                      elevation: 0,
                                      foregroundColor: Colors.black,
                                      minimumSize: const Size(0, 30),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Align(
                                  alignment: AlignmentDirectional(-1, 0),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                      0,
                                      0,
                                      107,
                                      0,
                                    ),
                                    child: Text('Date'),
                                  ),
                                ),
                                Align(
                                  alignment: AlignmentDirectional(-1, 0),
                                  child: Text(
                                    '20-04-2025',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 4),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Align(
                                  alignment: AlignmentDirectional(-1, 0),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                      0,
                                      0,
                                      104,
                                      0,
                                    ),
                                    child: Text('Time'),
                                  ),
                                ),
                                Align(
                                  alignment: AlignmentDirectional(-1, 0),
                                  child: Text(
                                    '12.02',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 4),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Align(
                                  alignment: AlignmentDirectional(-1, 0),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                      0,
                                      0,
                                      73,
                                      0,
                                    ),
                                    child: Text('Procedure'),
                                  ),
                                ),
                                Align(
                                  alignment: AlignmentDirectional(-1, 0),
                                  child: Text(
                                    'TURP',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 4),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Align(
                                  alignment: AlignmentDirectional(-1, 0),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                      0,
                                      0,
                                      30,
                                      0,
                                    ),
                                    child: Text('Entrusment Level'),
                                  ),
                                ),
                                Align(
                                  alignment: AlignmentDirectional(-1, 0),
                                  child: Text(
                                    'Indirect Supervision',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 4),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Align(
                                  alignment: AlignmentDirectional(-1, 0),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                      0,
                                      0,
                                      40,
                                      0,
                                    ),
                                    child: Text('Notes'),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 4),
                            Container(
                              width: 100,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(10),
                                child: Text(
                                  'During procedure I still have difficulty with hemostasis.',
                                  textAlign: TextAlign.left,
                                ),
                              ),
                            ),
                            SizedBox(height: 4),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Padding(
                    padding: EdgeInsets.all(4),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Criteria Assessment",
                          textAlign: TextAlign.left,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14.sp,
                          ),
                        ),
                        const SizedBox(height: 16),
                        // Filled Evaluation Items Section
                        ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: filledItems.length,
                          itemBuilder: (context, idx) {
                            final item = filledItems[idx];
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 4.0,
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${idx + 1}.',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                  Container(
                                    width: 32,
                                    height: 32,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: Colors.black,
                                        width: 1.5,
                                      ),
                                      borderRadius: BorderRadius.circular(6),
                                      color: Colors.white,
                                    ),
                                    child: Text(
                                      item['grade'] ?? '',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      '${item['value']}: ${item['description']}',
                                      style: TextStyle(fontSize: 15),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 16),
                        Text(
                          "Final Evaluation",
                          textAlign: TextAlign.left,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14.sp,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Text(
                              'Overall Score:',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            SizedBox(width: 16),
                            Expanded(
                              child: CustomFormField(
                                isRead: true,
                                hintText: "A",
                                onChanged: (value) {
                                  // Handle feedback input
                                },
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          "Time Mini CEX",
                          textAlign: TextAlign.left,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14.sp,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Text(
                              'Observation',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            SizedBox(width: 16),
                            Expanded(
                              child: SizedBox(
                                width: 1,
                                child: CustomFormField(
                                  isRead: true,
                                  hintText: "0",
                                  suffixIcon: Icon(
                                    Icons.timer,
                                    color: Colors.grey,
                                  ),
                                  onChanged: (value) {
                                    // Handle feedback input
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Text(
                              'Feedback',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            SizedBox(width: 16),
                            Expanded(
                              child: CustomFormField(
                                isRead: true,
                                width: 1.w,
                                hintText: "0",
                                suffixIcon: Icon(
                                  Icons.timer,
                                  color: Colors.grey,
                                ),
                                onChanged: (value) {
                                  // Handle feedback input
                                },
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        CustomTitleFormText(
                          text: "Student Satisfaction with MiniCEX",
                        ),
                        RatingSelector(
                          enabled: false,
                          initialValue: 5,
                          onChanged: (value) {
                            print("Selected rating: $value");
                          },
                        ),
                        const SizedBox(height: 16),
                        Text(
                          "Feedback (Opsional)",
                          textAlign: TextAlign.left,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14.sp,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: CustomFormField(
                                isRead: true,
                                hintText: "Enter your feedback here",
                                onChanged: (value) {
                                  // Handle feedback input
                                },
                              ),
                            ),
                            SizedBox(width: 8),
                            IconButton(
                              icon: Icon(_isRecording ? Icons.stop : Icons.mic),
                              color: Colors.blue,
                              disabledColor: Colors.grey,
                              onPressed: null,
                            ),
                            IconButton(
                              icon: Icon(Icons.play_arrow),
                              color: Colors.green,
                              disabledColor: Colors.grey,
                              onPressed: null,
                            ),
                          ],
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
    );
  }
}
