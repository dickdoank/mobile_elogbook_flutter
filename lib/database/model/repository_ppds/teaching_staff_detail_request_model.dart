class TeachingStaffDetailRequestModel {
  final int konsulenId;

  TeachingStaffDetailRequestModel({required this.konsulenId});

  factory TeachingStaffDetailRequestModel.fromJson(Map<String, dynamic> json) {
    return TeachingStaffDetailRequestModel(
      konsulenId: json['konsulen_id'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'konsulen_id': konsulenId,
      'showRelatedData': true,
      'is_deletable': true,
    };
  }
}
