// To parse this JSON data, do
//
//     final divisExamResponseModel = divisExamResponseModelFromJson(jsonString);

import 'dart:convert';

DivisionExamResponseModel divisExamResponseModelFromJson(String str) =>
    DivisionExamResponseModel.fromJson(json.decode(str));

String divisExamResponseModelToJson(DivisionExamResponseModel data) =>
    json.encode(data.toJson());

class DivisionExamResponseModel {
  int status;
  String statusMessage;
  int dataCount;
  List<Datum> data;

  DivisionExamResponseModel({
    required this.status,
    required this.statusMessage,
    required this.dataCount,
    required this.data,
  });

  factory DivisionExamResponseModel.fromJson(Map<String, dynamic> json) =>
      DivisionExamResponseModel(
        status: json["status"],
        statusMessage: json["statusMessage"],
        dataCount: json["dataCount"],
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "dataCount": dataCount,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class Datum {
  int id;
  String name;
  String desc;
  String hospitalId;

  Datum({
    required this.id,
    required this.name,
    required this.desc,
    required this.hospitalId,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    name: json["name"],
    desc: json["desc"],
    hospitalId: json["rumah_sakit_id"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "desc": desc,
    "rumah_sakit_id": hospitalId,
  };
}
