class ProfileModel {
  final String name;
  final String role;
  final String university;
  final String major;
  final String semester;
  final String hospital;
  final String email;
  final String phone;
  final String gender;
  final String avatar;
  final String address;
  String? dob;
  String? spesialisasi;

  ProfileModel({
    required this.name,
    required this.avatar,
    required this.role,
    required this.university,
    required this.major,
    this.dob,
    required this.semester,
    required this.hospital,
    required this.email,
    required this.phone,
    required this.gender,
    required this.address,
    this.spesialisasi,
  });
}
