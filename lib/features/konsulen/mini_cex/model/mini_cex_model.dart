class ActiveMiniCexModel {
  final String title;
  final String date;
  final int status;
  final List<UserMiniCexModel> users;

  ActiveMiniCexModel({
    required this.title,
    required this.date,
    required this.status,
    required this.users,
  });
}

class UserMiniCexModel {
  final String name;
  final String semester;
  final String program;
  final String university;
  final String imageUrl;
  final int notifications;

  UserMiniCexModel({
    required this.name,
    required this.semester,
    required this.program,
    required this.university,
    required this.imageUrl,
    required this.notifications,
  });
}

class UserUserMiniCexDetailModel {
  final String name;
  final String date;
  final String time;
  final int status;
  final String procedure;

  UserUserMiniCexDetailModel({
    required this.name,
    required this.date,
    required this.time,
    required this.status,
    required this.procedure,
  });
}

// enum AssessmentType { initial, simulated, regional, spinal }
