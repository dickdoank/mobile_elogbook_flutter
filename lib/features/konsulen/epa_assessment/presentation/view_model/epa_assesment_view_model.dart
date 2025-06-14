import 'package:flutter/material.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view_model/active_assessment_model.dart';

class EpaAssesmentViewModel extends ChangeNotifier {
  final List<ActiveAssessmentModel> _assessments = [
    ActiveAssessmentModel(
      title: 'Initial Assessment',
      date: 'Updated 14 April, 2025',
      type: AssessmentType.initial,
      users: dummyUsers,
    ),
    ActiveAssessmentModel(
      title: 'Simulated Assessment',
      date: 'Updated 14 April, 2025',
      type: AssessmentType.simulated,
      users: dummyUsers,
    ),
    ActiveAssessmentModel(
      title: 'Regional Assessment',
      date: 'Updated 14 April, 2025',
      type: AssessmentType.regional,
      users: dummyUsers,
    ),
    ActiveAssessmentModel(
      title: 'Spinal Assessment',
      date: 'Updated 14 April, 2025',
      type: AssessmentType.spinal,
      users: dummyUsers,
    ),
  ];


  List<ActiveAssessmentModel> get assessments => _assessments;
}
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
    notifications: 1,
  ),
];