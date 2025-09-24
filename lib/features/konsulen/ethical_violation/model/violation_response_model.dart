class ViolationResponseModel {
  final int? status;
  final String? statusMessage;

  ViolationResponseModel({this.status, this.statusMessage});

  factory ViolationResponseModel.fromJson(Map<String, dynamic> json) {
    return ViolationResponseModel(
      status: json['status'],
      statusMessage: json['statusMessage'],
    );
  }

  Map<String, dynamic> toJson() {
    return {"status": status, "statusMessage": statusMessage};
  }
}
