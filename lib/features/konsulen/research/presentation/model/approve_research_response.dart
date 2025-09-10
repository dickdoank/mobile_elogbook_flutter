class ApproveResearchResponse {
  final bool success;
  final String? message;

  ApproveResearchResponse({required this.success, this.message});

  factory ApproveResearchResponse.fromJson(Map<String, dynamic> json) {
    return ApproveResearchResponse(
      success: json['success'] == true,
      message: json['message']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {"success": success, "message": message};
  }
}
