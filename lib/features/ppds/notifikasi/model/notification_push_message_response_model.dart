// To parse this JSON data, do
//
//     final notificationPushMessageResponseModel = notificationPushMessageResponseModelFromJson(jsonString);

import 'dart:convert';

NotificationPushMessageResponseModel
notificationPushMessageResponseModelFromJson(String str) =>
    NotificationPushMessageResponseModel.fromJson(json.decode(str));

String notificationPushMessageResponseModelToJson(
  NotificationPushMessageResponseModel data,
) => json.encode(data.toJson());

class NotificationPushMessageResponseModel {
  String? message;
  int? successCount;
  int? failureCount;

  NotificationPushMessageResponseModel({
    this.message,
    this.successCount,
    this.failureCount,
  });

  factory NotificationPushMessageResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => NotificationPushMessageResponseModel(
    message: json["message"],
    successCount: json["success_count"],
    failureCount: json["failure_count"],
  );

  Map<String, dynamic> toJson() => {
    "message": message,
    "success_count": successCount,
    "failure_count": failureCount,
  };
}
