import 'package:flutter/material.dart';

import '../view_model/active_assessment_model.dart';

class ActiveAssessmentSecreen extends StatefulWidget {
  const ActiveAssessmentSecreen({super.key});

  @override
  State<ActiveAssessmentSecreen> createState() =>
      _ActiveAssessmentSecreenState();
}

class _ActiveAssessmentSecreenState extends State<ActiveAssessmentSecreen> {
  // Track which assessment is expanded
  AssessmentType? _expandedSection;

  // Dummy data for demonstration
  List<UserModel> dummyUsers = [
    UserModel(
      name: 'Reno Pino Putra',
      semester: 'Semester 4',
      program: 'PPDS Urologi',
      university: 'Universitas Indonesia',
      imageUrl: 'https://via.placeholder.com/150',
      notifications: 2,
    ),
    UserModel(
      name: 'Naomi Marbun',
      semester: 'Semester 4',
      program: 'PPDS Urologi',
      university: 'Universitas Indonesia',
      imageUrl: 'https://via.placeholder.com/150',
      notifications: 2,
    ),
    UserModel(
      name: 'Sidik Mochtar',
      semester: 'Semester 4',
      program: 'PPDS Urologi',
      university: 'Universitas Indonesia',
      imageUrl: 'https://via.placeholder.com/150',
      notifications: 3,
    ),
  ];

  final List<ActiveAssessmentModel> assessments = [
    ActiveAssessmentModel(
      title: 'Active Assessment',
      date: 'Last entry: 10 April, 2025',
      type: AssessmentType.initial,
      users: [],
    ),
    ActiveAssessmentModel(
      title: 'Completed Assessment',
      date: 'Last entry: 10 April, 2025',
      type: AssessmentType.simulated,
      users: [],
    ),
    ActiveAssessmentModel(
      title: 'Rejected Assessment',
      date: 'Last entry: 10 April, 2025',
      type: AssessmentType.regional,
      users: [],
    ),
    ActiveAssessmentModel(
      title: 'Expired Assessment',
      date: 'Last entry: 10 April, 2025',
      type: AssessmentType.spinal,
      users: [],
    ),
  ];

  Color getCardColor(AssessmentType type) {
    switch (type) {
      case AssessmentType.initial:
        return Colors.yellow.shade100;
      case AssessmentType.simulated:
        return Colors.blue.shade100;
      case AssessmentType.regional:
        return Colors.red.shade100;
      case AssessmentType.spinal:
        return Colors.grey.shade300;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Procedure Log'),
        leading: const BackButton(),
      ),
      body: SingleChildScrollView(
        child: Column(
          children:
              assessments.map((assessment) {
                final isExpanded = _expandedSection == assessment.type;
                final shouldShowUsers =
                    assessment.type == AssessmentType.initial;
                return Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _expandedSection =
                              isExpanded ? null : assessment.type;
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(
                          vertical: 8.0,
                          horizontal: 16,
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: 16.0,
                          horizontal: 12,
                        ),
                        decoration: BoxDecoration(
                          color: getCardColor(assessment.type),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.blue.shade200,
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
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
                    ),
                    if (isExpanded && shouldShowUsers)
                      Column(
                        children:
                            dummyUsers.map((user) {
                              return Container(
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 16.0,
                                  vertical: 6,
                                ),
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: [
                                    BoxShadow(
                                      blurRadius: 5,
                                      color: Colors.grey.withOpacity(0.2),
                                    ),
                                  ],
                                ),
                                child: ListTile(
                                  leading: CircleAvatar(
                                    backgroundImage: NetworkImage(
                                      user.imageUrl,
                                    ),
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
                                      const Icon(Icons.notifications_none),
                                      if (user.notifications > 0)
                                        Container(
                                          padding: const EdgeInsets.all(4),
                                          decoration: BoxDecoration(
                                            color: Colors.orange,
                                            shape: BoxShape.circle,
                                          ),
                                          child: Text(
                                            '${user.notifications}',
                                            style: const TextStyle(
                                              fontSize: 10,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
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
