// To parse this JSON data, do
//
//     final statusLogResponseModel = statusLogResponseModelFromJson(jsonString);

import 'dart:convert';

StatusLogResponseModel statusLogResponseModelFromJson(String str) =>
    StatusLogResponseModel.fromJson(json.decode(str));

String statusLogResponseModelToJson(StatusLogResponseModel data) =>
    json.encode(data.toJson());

class StatusLogResponseModel {
  int? status;
  String? statusMessage;
  int? dataCount;
  List<StatusLogResponseData>? data;

  StatusLogResponseModel({
    this.status,
    this.statusMessage,
    this.dataCount,
    this.data,
  });

  factory StatusLogResponseModel.fromJson(Map<String, dynamic> json) =>
      StatusLogResponseModel(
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
