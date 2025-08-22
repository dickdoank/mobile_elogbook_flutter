// To parse this JSON data, do
//
//     final fokcusExamResponseModel = fokcusExamResponseModelFromJson(jsonString);

import 'dart:convert';

FocusExamResponseModel fokcusExamResponseModelFromJson(String str) =>
    FocusExamResponseModel.fromJson(json.decode(str));

String fokcusExamResponseModelToJson(FocusExamResponseModel data) =>
    json.encode(data.toJson());

class FocusExamResponseModel {
  int status;
  String statusMessage;
  int dataCount;
  List<FocusExamData> data;

  FocusExamResponseModel({
    required this.status,
    required this.statusMessage,
    required this.dataCount,
    required this.data,
  });

  factory FocusExamResponseModel.fromJson(Map<String, dynamic> json) =>
      FocusExamResponseModel(
        status: json["status"],
        statusMessage: json["statusMessage"],
        dataCount: json["dataCount"],
        data: List<FocusExamData>.from(
          json["data"].map((x) => FocusExamData.fromJson(x)),
        ),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "dataCount": dataCount,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class FocusExamData {
  int id;
  String name;
  String desc;

  FocusExamData({required this.id, required this.name, required this.desc});

  factory FocusExamData.fromJson(Map<String, dynamic> json) =>
      FocusExamData(id: json["id"], name: json["name"], desc: json["desc"]);

  Map<String, dynamic> toJson() => {"id": id, "name": name, "desc": desc};
}
