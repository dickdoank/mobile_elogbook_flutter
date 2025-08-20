// To parse this JSON data, do
//
//     final levelOfComplexityResponse = levelOfComplexityResponseFromJson(jsonString);

import 'dart:convert';

LevelOfComplexityResponse levelOfComplexityResponseFromJson(String str) =>
    LevelOfComplexityResponse.fromJson(json.decode(str));

String levelOfComplexityResponseToJson(LevelOfComplexityResponse data) =>
    json.encode(data.toJson());

class LevelOfComplexityResponse {
  int status;
  String statusMessage;
  int dataCount;
  List<DataLevelOfComplexity> data;

  LevelOfComplexityResponse({
    required this.status,
    required this.statusMessage,
    required this.dataCount,
    required this.data,
  });

  factory LevelOfComplexityResponse.fromJson(Map<String, dynamic> json) =>
      LevelOfComplexityResponse(
        status: json["status"],
        statusMessage: json["statusMessage"],
        dataCount: json["dataCount"],
        data: List<DataLevelOfComplexity>.from(
          json["data"].map((x) => DataLevelOfComplexity.fromJson(x)),
        ),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "dataCount": dataCount,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class DataLevelOfComplexity {
  int id;
  String name;
  dynamic romawiGrader;
  String desc;
  String type;
  String groub;
  String order;

  DataLevelOfComplexity({
    required this.id,
    required this.name,
    required this.romawiGrader,
    required this.desc,
    required this.type,
    required this.groub,
    required this.order,
  });

  factory DataLevelOfComplexity.fromJson(Map<String, dynamic> json) =>
      DataLevelOfComplexity(
        id: json["id"],
        name: json["name"],
        romawiGrader: json["romawi_grader"],
        desc: json["desc"],
        type: json["type"],
        groub: json["groub"],
        order: json["order"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "romawi_grader": romawiGrader,
    "desc": desc,
    "type": type,
    "groub": groub,
    "order": order,
  };
}
