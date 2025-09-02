// To parse this JSON data, do
//
//     final statusLogResponseModel = statusLogResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:urolog/features/konsulen/epa_assessment/response/status_log_response_model_konsulen.dart';

StatusLogResponseModelKonsulen statusLogResponseModelFromJson(String str) =>
    StatusLogResponseModelKonsulen.fromJson(json.decode(str));

String statusLogResponseModelToJson(StatusLogResponseModelKonsulen data) =>
    json.encode(data.toJson());

class StatusLogResponseModelKonsulen {
  int? status;
  String? statusMessage;
  int? dataCount;
  List<StatusLogResponseData>? data;

  StatusLogResponseModelKonsulen({
    this.status,
    this.statusMessage,
    this.dataCount,
    this.data,
  });

  factory StatusLogResponseModelKonsulen.fromJson(Map<String, dynamic> json) =>
      StatusLogResponseModelKonsulen(
        status: json["status"],
        statusMessage: json["statusMessage"],
        dataCount: json["dataCount"],
        data:
        json["data"] == null
            ? []
            : List<StatusLogResponseData>.from(
          json["data"]!.map((x) => StatusLogResponseData.fromJson(x)),
        ),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "dataCount": dataCount,
    "data":
    data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class StatusLogResponseData {
  int? id;
  String? type;
  String? category;
  String? name;
  String? desc;

  StatusLogResponseData({
    this.id,
    this.type,
    this.category,
    this.name,
    this.desc,
  });

  factory StatusLogResponseData.fromJson(Map<String, dynamic> json) =>
      StatusLogResponseData(
        id: json["id"],
        type: json["type"],
        category: json["category"],
        name: json["name"],
        desc: json["desc"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type": type,
    "category": category,
    "name": name,
    "desc": desc,
  };
}
