// To parse this JSON data, do
//
//     final setupIndexResponseModel = setupIndexResponseModelFromJson(jsonString);

import 'dart:convert';

SetupIndexResponseModel setupIndexResponseModelFromJson(String str) =>
    SetupIndexResponseModel.fromJson(json.decode(str));

String setupIndexResponseModelToJson(SetupIndexResponseModel data) =>
    json.encode(data.toJson());

class SetupIndexResponseModel {
  int? status;
  String? statusMessage;
  int? dataCount;
  List<SetupIndexResponseData>? data;

  SetupIndexResponseModel({
    this.status,
    this.statusMessage,
    this.dataCount,
    this.data,
  });

  /// ✅ fallback empty
  factory SetupIndexResponseModel.empty([String? msg]) =>
      SetupIndexResponseModel(
        status: 0,
        statusMessage: msg ?? "No items available",
        dataCount: 0,
        data: const [],
      );

  factory SetupIndexResponseModel.fromJson(Map<String, dynamic> json) =>
      SetupIndexResponseModel(
        status: json["status"],
        statusMessage: json["statusMessage"],
        dataCount: json["dataCount"],
        data:
            json["data"] == null
                ? []
                : List<SetupIndexResponseData>.from(
                  json["data"]!.map((x) => SetupIndexResponseData.fromJson(x)),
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

class SetupIndexResponseData {
  int? id;
  String? setupName;
  String? setupValue;
  String? normalName;
  String? type;

  SetupIndexResponseData({
    this.id,
    this.setupName,
    this.setupValue,
    this.normalName,
    this.type,
  });

  /// ✅ fallback empty
  factory SetupIndexResponseData.empty() => SetupIndexResponseData(
    id: 0,
    setupName: '',
    setupValue: '',
    normalName: '',
    type: '',
  );

  factory SetupIndexResponseData.fromJson(Map<String, dynamic> json) =>
      SetupIndexResponseData(
        id: json["id"],
        setupName: json["setup_name"],
        setupValue: json["setup_value"],
        normalName: json["normal_name"],
        type: json["type"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "setup_name": setupName,
    "setup_value": setupValue,
    "normal_name": normalName,
    "type": type,
  };
}
