class ActiveAssessmentModel {
  final String title;
  final String date;
  final AssessmentType type;
  final List<UserModel> users;

  ActiveAssessmentModel({
    required this.title,
    required this.date,
    required this.type,
    required this.users,
  });
}

class UserModel {
  final String name;
  final String semester;
  final String program;
  final String university;
  final String imageUrl;
  final int notifications;

  UserModel({
    required this.name,
    required this.semester,
    required this.program,
    required this.university,
    required this.imageUrl,
    required this.notifications,
  });
}

enum AssessmentType { initial, simulated, regional, spinal }