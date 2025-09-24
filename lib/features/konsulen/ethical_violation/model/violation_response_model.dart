class ViolationResponseModel {
  final bool success;
  final String message;

  ViolationResponseModel({required this.success, required this.message});

  factory ViolationResponseModel.fromJson(Map<String, dynamic> json) {
    return ViolationResponseModel(
      success: json["success"] ?? false,
      message: json["message"] ?? "",
    );
  }
}
