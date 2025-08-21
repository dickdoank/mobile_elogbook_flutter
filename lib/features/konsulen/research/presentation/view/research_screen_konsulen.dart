import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';
import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/features/konsulen/research/presentation/view_model/research_konsulen_model.dart';
import 'package:urolog/gen/assets.gen.dart';

class ResearchScreenKonsulen extends StatefulWidget {
  const ResearchScreenKonsulen({super.key});

  @override
  State<ResearchScreenKonsulen> createState() => _ResearchScreenKonsulenState();
}

class _ResearchScreenKonsulenState extends State<ResearchScreenKonsulen> {
  // Track which assessment is expanded
  int? _expandedSection;
  String? _expandedUser;

  // Dummy data for demonstration
  List<UserResearchModel> dummyUsers = [
    UserResearchModel(
      name: 'Reno Pino Putra',
      semester: 'Semester 4',
      program: 'PPDS Urologi',
      university: 'Universitas Indonesia',
      imageUrl: 'https://i.pravatar.cc/150?img=68',
      notifications: 2,
    ),
    UserResearchModel(
      name: 'Naomi Marbun',
      semester: 'Semester 4',
      program: 'PPDS Urologi',
      university: 'Universitas Indonesia',
      imageUrl: 'https://i.pravatar.cc/150?img=43',
      notifications: 2,
    ),
    UserResearchModel(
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
        return 'Approved';
      case 2:
        return 'Rejected';
      default:
        return 'Unknown';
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

  final List<ActiveResearchModel> assessments = [
    ActiveResearchModel(
      title: 'Active Research',
      date: 'Last entry: 10 April, 2025',
      status: 0,
      users: [],
    ),
    ActiveResearchModel(
      title: 'Completed Research',
      date: 'Last entry: 10 April, 2025',
      status: 1,
      users: [],
    ),
  ];

  Color getCardColor(int status) {
    switch (status) {
      case 0:
        return Colors.yellow.shade300;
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
        return Colors.yellow.shade200;
      case 1:
        return Colors.blue.shade200;
      case 2:
        return Colors.red.shade200;
      case 3:
        return Colors.grey.shade200;
      default:
        return Colors.grey.shade200;
    }
  }

  Color getUserAssessmentCardColor(int status) {
    switch (status) {
      case 0:
        return Colors.yellow.shade100;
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Research'),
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
                              return Column(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      nav.toResearchDetailKonsulen(
                                        assessment.status,
                                      );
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
                                          onBackgroundImageError: (_, __) {},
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
                                        trailing:
                                            user.notifications > 0
                                                ? Stack(
                                                  alignment: Alignment.topRight,
                                                  children: [
                                                    const Icon(
                                                      Icons.notifications_none,
                                                    ),
                                                    Positioned(
                                                      right: 0,
                                                      top: 0,
                                                      child: Container(
                                                        padding:
                                                            const EdgeInsets.all(
                                                              4,
                                                            ),
                                                        decoration:
                                                            const BoxDecoration(
                                                              color:
                                                                  Colors.orange,
                                                              shape:
                                                                  BoxShape
                                                                      .circle,
                                                            ),
                                                        constraints:
                                                            const BoxConstraints(
                                                              minWidth: 18,
                                                              minHeight: 18,
                                                            ),
                                                        child: Text(
                                                          '${user.notifications}',
                                                          style:
                                                              const TextStyle(
                                                                color:
                                                                    Colors
                                                                        .white,
                                                                fontSize: 10,
                                                              ),
                                                          textAlign:
                                                              TextAlign.center,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                )
                                                : const Icon(
                                                  Icons.notifications_none,
                                                ),
                                      ),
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
