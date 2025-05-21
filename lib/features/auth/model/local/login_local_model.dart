import 'package:hive/hive.dart';

part 'login_local_model.g.dart';

@HiveType(typeId: 3)
class LoginLocalModel {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String userName;

  @HiveField(2)
  final String userEmail;

  @HiveField(3)
  final String userPhone;

  @HiveField(4)
  final String image;

  @HiveField(5)
  final String? semesterName;

  @HiveField(6)
  final String? majorName;

  @HiveField(7)
  final String? universityName;

  LoginLocalModel({
    required this.id,
    required this.userName,
    required this.userEmail,
    required this.userPhone,
    required this.image,
    required this.semesterName,
    required this.majorName,
    required this.universityName,
  });

  // CopyWith method
  LoginLocalModel copyWith({
    required String id,
    String? userName,
    String? userEmail,
    String? userPhone,
    String? image,
    String? semesterName,
    String? majorName,
    String? universityName,
  }) {
    return LoginLocalModel(
      id: id,
      userName: userName ?? this.userName,
      userEmail: userEmail ?? this.userEmail,
      userPhone: userPhone ?? this.userPhone,
      image: image ?? this.image,
      semesterName: semesterName ?? this.semesterName,
      majorName: majorName ?? this.majorName,
      universityName: universityName ?? this.universityName,
    );
  }

  // Optional: JSON serialization
  factory LoginLocalModel.fromJson(Map<String, dynamic> json) {
    return LoginLocalModel(
      id: json['id'] ?? '',
      userName: json['userName'] ?? '',
      userEmail: json['userEmail'] ?? '',
      userPhone: json['userPhone'] ?? '',
      image: json['image'] ?? '',
      semesterName: json['semesterName'] ?? '',
      majorName: json['majorName'] ?? '',
      universityName: json['universityName'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userName': userName,
      'userEmail': userEmail,
      'userPhone': userPhone,
      'image': image,
      'semesterName': semesterName,
      'majorName': majorName,
      'universityName': universityName,
    };
  }
}
