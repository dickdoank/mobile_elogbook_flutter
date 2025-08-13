class ActiveAssessmentModel {
  final String title;
  final String date;
  final int status;
  final List<UserModel> users;

  ActiveAssessmentModel({
    required this.title,
    required this.date,
    required this.status,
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

class UserAssessmentModel {
  final String name;
  final String date;
  final String time;
  final int status;
  final String procedure;

  UserAssessmentModel({
    required this.name,
    required this.date,
    required this.time,
    required this.status,
    required this.procedure,
  });
}

// enum AssessmentType { initial, simulated, regional, spinal }
