class ActiveResearchModel {
  final String title;
  final String date;
  final int status;
  final List<UserResearchModel> users;

  ActiveResearchModel({
    required this.title,
    required this.date,
    required this.status,
    required this.users,
  });
}

class UserResearchModel {
  final String name;
  final String semester;
  final String program;
  final String university;
  final String imageUrl;
  final int notifications;

  UserResearchModel({
    required this.name,
    required this.semester,
    required this.program,
    required this.university,
    required this.imageUrl,
    required this.notifications,
  });
}
