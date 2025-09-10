import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
import 'package:shimmer/shimmer.dart';
import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/gen/assets.gen.dart';
import 'package:urolog/gen/colors.gen.dart';
import 'package:urolog/shared/common_widgets/custom_form_field.dart';
import 'package:urolog/shared/widgets/custom_app_bar.dart';

import '../view_model/active_assessment_model.dart';

class ActiveAssessmentSecreen extends StatefulWidget {
  const ActiveAssessmentSecreen({super.key});

  @override
  State<ActiveAssessmentSecreen> createState() =>
      _ActiveAssessmentSecreenState();
}

class _ActiveAssessmentSecreenState extends State<ActiveAssessmentSecreen> {
  // Track which assessment is expanded
  int? _expandedSection;
  String? _expandedUser;
  final AudioRecorder _recorder = AudioRecorder();
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _isRecording = false;
  String? _audioPath;
  // late stt.SpeechToText _speech;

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

  // Dummy data for demonstration
  List<UserModel> dummyUsers = [
    UserModel(
      name: 'Reno Pino Putra',
      semester: 'Semester 4',
      program: 'PPDS Urologi',
      university: 'Universitas Indonesia',
      imageUrl: 'https://i.pravatar.cc/150?img=68',
      notifications: 2,
    ),
    UserModel(
      name: 'Naomi Marbun',
      semester: 'Semester 4',
      program: 'PPDS Urologi',
      university: 'Universitas Indonesia',
      imageUrl: 'https://i.pravatar.cc/150?img=43',
      notifications: 2,
    ),
    UserModel(
      name: 'Sidik Mochtar',
      semester: 'Semester 4',
      program: 'PPDS Urologi',
      university: 'Universitas Indonesia',
      imageUrl: 'https://i.pravatar.cc/150?img=33',
      notifications: 3,
    ),
  ];

  String getStatusText(int status) {
    switch (status) {
      case 0:
        return 'Pending';
      case 1:
        return 'Approve';
      case 2:
        return 'Rejected';
      default:
        return 'Expired';
    }
  }

  Color getStatusColor(int status) {
    switch (status) {
      case 0:
        return Colors.orange;
      case 1:
        return Colors.green;
      case 2:
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  List<UserAssessmentModel> userAssessmentModel = [];

  final procedures = ['TURP', 'PCNL', 'URS', 'Cystoscopy', 'Nephrectomy'];
  final statuses = [
    0,
    1,
    2,
    3,
  ]; // e.g., 0 = pending, 1 = approved, 2 = rejected

  void generateUserAssessments() {
    for (var user in dummyUsers) {
      for (int i = 0; i < 9; i++) {
        userAssessmentModel.add(
          UserAssessmentModel(
            name: user.name,
            date: '20-${(i % 12 + 1).toString().padLeft(2, '0')}-2025',
            time: '${10 + (i % 5)}:${(i * 7) % 60}'.padLeft(2, '0'),
            procedure: procedures[i % procedures.length],
            status: statuses[i % statuses.length],
          ),
        );
      }
    }
  }

  @override
  void initState() {
    super.initState();
    generateUserAssessments();
  }

  final List<ActiveAssessmentModel> assessments = [
    ActiveAssessmentModel(
      title: 'Active Assessment',
      date: 'Last entry: 10 April, 2025',
      status: 0,
      users: [],
    ),
    ActiveAssessmentModel(
      title: 'Completed Assessment',
      date: 'Last entry: 10 April, 2025',
      status: 1,
      users: [],
    ),
    ActiveAssessmentModel(
      title: 'Rejected Assessment',
      date: 'Last entry: 10 April, 2025',
      status: 2,
      users: [],
    ),
    ActiveAssessmentModel(
      title: 'Expired Assessment',
      date: 'Last entry: 10 April, 2025',
      status: 3,
      users: [],
    ),
  ];

  Color getCardColor(int status) {
    switch (status) {
      case 0:
        return AppColors.mainYellowThirdColor;
      case 1:
        return Colors.blue.shade300;
      case 2:
        return Colors.red.shade300;
      case 3:
        return Colors.grey.shade300;
      default:
        return Colors.grey.shade300;
    }
  }

  Color getUserCardColor(int status) {
    switch (status) {
      case 0:
        return AppColors.mainYellowColor;
      case 1:
        return AppColors.mainBlueColor;
      case 2:
        return Colors.red.shade100;
      case 3:
        return Colors.grey.shade200;
      default:
        return Colors.grey.shade200;
    }
  }

  Color getUserAssessmentCardColor(int status) {
    switch (status) {
      case 0:
        return AppColors.mainYellowColor;
      case 1:
        return Colors.blue.shade100;
      case 2:
        return Colors.red.shade100;
      case 3:
        return Colors.grey.shade100;
      default:
        return Colors.grey.shade100;
    }
  }

  void _showRejectDialog(BuildContext context, String name) {
    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            contentPadding: EdgeInsets.all(20),
            content: StatefulBuilder(
              builder:
                  (context, setState) => Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Confirmation',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),

                      SizedBox(height: 12),
                      Text(
                        'Kindly Review your input before proceeding',
                        style: TextStyle(
                          fontWeight: FontWeight.normal,
                          fontSize: 10,
                        ),
                      ),

                      SizedBox(height: 12),

                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Feedback (Optional)',
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: CustomFormField(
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
                            onPressed: () {
                              if (_isRecording) {
                                // Use parent setState to update icon
                                setState(() {
                                  _isRecording = false;
                                  _stopRecording();
                                });
                              } else {
                                setState(() {
                                  _isRecording = true;
                                  _startRecording();
                                });
                              }
                            },
                          ),
                          IconButton(
                            icon: Icon(Icons.play_arrow),
                            color: Colors.green,
                            onPressed: _audioPath != null ? _playAudio : null,
                          ),
                        ],
                      ),
                      SizedBox(height: 24),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                // _speech.stop();
                                Navigator.of(context).pop();
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.grey.shade400,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: Text("Back"),
                            ),
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                // print('Date: $selectedDate');
                                // print('Note: ${_noteController.text}');
                                // _speech.stop();
                                // Navigator.pop(context);
                                Navigator.of(context).pop();
                                _showSuccessDialog();
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFF003366),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: Text("Submit"),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
            ),
          ),
    );
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder:
          (context) => AlertDialog(
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(Icons.close_rounded, color: Colors.red, size: 64),
                SizedBox(height: 16),
                Text(
                  'Assessment Has Been Rejected!',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
    );
    Future.delayed(Duration(seconds: 2), () {
      if (mounted) {
        Navigator.of(context).pop();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Procedure Log',
        onBackPressed: () {
          // Custom back action or fallback to Navigator.pop()
          Navigator.of(context).pop();
        },
      ),
      body: SingleChildScrollView(
        child: Column(
          children:
              assessments.map((assessment) {
                final isExpanded = _expandedSection == assessment.status;
                final shouldShowUsers = assessment.status;
                return Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _expandedSection =
                              isExpanded ? null : assessment.status;
                        });
                      },
                      child: Card(
                        color:
                            (assessment.status == 0)
                                ? const Color(0xFFFFF1C7)
                                : (assessment.status == 1)
                                ? const Color(0xFFBCDDFF)
                                : (assessment.status == 2)
                                ? const Color(0xFFFF9C9C)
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
                    if (isExpanded)
                      Column(
                        children:
                            dummyUsers.map((user) {
                              final isUserExpanded = _expandedUser == user.name;

                              // Filter assessments for this user
                              final userAssessments =
                                  userAssessmentModel
                                      .where(
                                        (assessment) =>
                                            assessment.name == user.name &&
                                            assessment.status ==
                                                shouldShowUsers,
                                      )
                                      .toList();
                              final int userAssessmentCount =
                                  userAssessments.length;
                              return Column(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _expandedUser =
                                            isUserExpanded ? null : user.name;
                                      });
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
                                        borderRadius: BorderRadius.circular(12),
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
                                          backgroundImage: NetworkImage(
                                            user.imageUrl,
                                          ),
                                          onBackgroundImageError: (_, _) {},
                                        ),
                                        title: Text(user.name),
                                        subtitle: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(user.semester),
                                            Text(
                                              '${user.program}\n${user.university}',
                                            ),
                                          ],
                                        ),
                                        trailing: Stack(
                                          alignment: Alignment.topRight,
                                          children: [
                                            const Icon(
                                              Icons.notifications_none,
                                            ),
                                            if (userAssessmentCount > 0)
                                              Container(
                                                padding: const EdgeInsets.all(
                                                  4,
                                                ),
                                                decoration: const BoxDecoration(
                                                  color: Colors.orange,
                                                  shape: BoxShape.circle,
                                                ),
                                                child: Text(
                                                  userAssessmentCount
                                                      .toString(),
                                                  style: const TextStyle(
                                                    fontSize: 10,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  if (isUserExpanded)
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16.0,
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children:
                                            userAssessments.map((assessment) {
                                              return Container(
                                                margin:
                                                    const EdgeInsets.symmetric(
                                                      vertical: 6,
                                                    ),
                                                padding: const EdgeInsets.all(
                                                  12,
                                                ),
                                                decoration: BoxDecoration(
                                                  color:
                                                      getUserAssessmentCardColor(
                                                        assessment.status,
                                                      ),
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                  border: Border.all(
                                                    color:
                                                        Colors
                                                            .blueGrey
                                                            .shade100,
                                                  ),
                                                ),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          'Date: ${assessment.date}',
                                                        ),
                                                        Text(
                                                          'Time: ${assessment.time}',
                                                        ),
                                                        Text(
                                                          'Procedure: ${assessment.procedure}',
                                                        ),
                                                      ],
                                                    ),
                                                    const SizedBox(height: 8),
                                                    Builder(
                                                      builder: (context) {
                                                        if (assessment.status ==
                                                            0) {
                                                          // Show left Close and right Check
                                                          return Row(
                                                            children: [
                                                              IconButton(
                                                                onPressed: () {
                                                                  _showRejectDialog(
                                                                    context,
                                                                    'Reject Assessment',
                                                                  );
                                                                },
                                                                icon: const Icon(
                                                                  Icons.close,
                                                                  color:
                                                                      Colors
                                                                          .red,
                                                                ),
                                                                style: IconButton.styleFrom(
                                                                  backgroundColor:
                                                                      Colors
                                                                          .white,
                                                                  shape:
                                                                      const CircleBorder(),
                                                                  side: const BorderSide(
                                                                    color:
                                                                        Colors
                                                                            .red,
                                                                  ),
                                                                ),
                                                              ),
                                                              const SizedBox(
                                                                width: 8,
                                                              ),
                                                              IconButton(
                                                                onPressed: () {
                                                                  nav.toApproveAssessment(
                                                                    0,
                                                                  );
                                                                },
                                                                icon: const Icon(
                                                                  Icons.check,
                                                                  color:
                                                                      Colors
                                                                          .green,
                                                                ),
                                                                style: IconButton.styleFrom(
                                                                  backgroundColor:
                                                                      Colors
                                                                          .white,
                                                                  shape:
                                                                      const CircleBorder(),
                                                                ),
                                                              ),
                                                            ],
                                                          );
                                                        } else if (assessment
                                                                .status ==
                                                            1) {
                                                          // Show only Check
                                                          return Row(
                                                            children: [
                                                              IconButton(
                                                                onPressed: () {
                                                                  nav.toApproveEpaAssessmentFeedback(
                                                                    0,
                                                                  );
                                                                },
                                                                icon: const Icon(
                                                                  Icons.check,
                                                                  color:
                                                                      Colors
                                                                          .white,
                                                                ),
                                                                style: IconButton.styleFrom(
                                                                  backgroundColor:
                                                                      Colors
                                                                          .green,
                                                                  shape:
                                                                      const CircleBorder(),
                                                                ),
                                                              ),
                                                            ],
                                                          );
                                                        } else if (assessment
                                                                .status ==
                                                            2) {
                                                          // Show only Close
                                                          return Row(
                                                            children: [
                                                              IconButton(
                                                                onPressed: () {
                                                                  nav.toApproveRejectedAssesmentKonsulen();
                                                                },
                                                                icon: const Icon(
                                                                  Icons.close,
                                                                  color:
                                                                      Colors
                                                                          .red,
                                                                ),
                                                                style: IconButton.styleFrom(
                                                                  backgroundColor:
                                                                      Colors
                                                                          .white,
                                                                  shape:
                                                                      const CircleBorder(),
                                                                  side: const BorderSide(
                                                                    color:
                                                                        Colors
                                                                            .red,
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          );
                                                        } else if (assessment
                                                                .status ==
                                                            2) {
                                                          // Show Expired
                                                          return Row(
                                                            children: [
                                                              IconButton(
                                                                onPressed: () {
                                                                  nav.toResearchRejectedKonsulen(
                                                                    2,
                                                                  );
                                                                },
                                                                icon: const Icon(
                                                                  Icons
                                                                      .hourglass_empty,
                                                                  color:
                                                                      Colors
                                                                          .grey,
                                                                ),
                                                                style: IconButton.styleFrom(
                                                                  backgroundColor:
                                                                      Colors
                                                                          .grey
                                                                          .shade400,
                                                                  shape:
                                                                      const CircleBorder(),
                                                                ),
                                                              ),
                                                            ],
                                                          );
                                                        } else {
                                                          // Show Expired
                                                          return Row(
                                                            children: [
                                                              IconButton(
                                                                onPressed: () {
                                                                  nav.toResearchRejectedKonsulen(
                                                                    3,
                                                                  );
                                                                },
                                                                icon: const Icon(
                                                                  Icons
                                                                      .hourglass_empty,
                                                                  color:
                                                                      Colors
                                                                          .grey,
                                                                ),
                                                                style: IconButton.styleFrom(
                                                                  backgroundColor:
                                                                      Colors
                                                                          .grey
                                                                          .shade400,
                                                                  shape:
                                                                      const CircleBorder(),
                                                                ),
                                                              ),
                                                            ],
                                                          );
                                                        }
                                                      },
                                                    ),
                                                  ],
                                                ),
                                              );
                                            }).toList(),
                                      ),
                                    ),
                                ],
                              );
                            }).toList(),
                      ),
                  ],
                );
              }).toList(),
        ),
      ),
    );
  }
}
