class ResidentPpdsDetailRequestModel {
  final int studentId;

  ResidentPpdsDetailRequestModel({required this.studentId});

  factory ResidentPpdsDetailRequestModel.fromJson(Map<String, dynamic> json) {
    return ResidentPpdsDetailRequestModel(
      studentId: json['mahasiswa_id'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "mahasiswa_id": studentId,
      "showRelatedData": false,
      "is_deletable": true,
      "additionalRelations": ['user', 'statusAkademis'],
    };
  }
}
