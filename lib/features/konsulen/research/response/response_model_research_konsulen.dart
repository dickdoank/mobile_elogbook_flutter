// To parse this JSON data, do
//
//     final responseModelResearchKonsulen = responseModelResearchKonsulenFromJson(jsonString);

import 'dart:convert';

ResponseModelResearchKonsulen responseModelResearchKonsulenFromJson(
  String str,
) => ResponseModelResearchKonsulen.fromJson(json.decode(str));

String responseModelResearchKonsulenToJson(
  ResponseModelResearchKonsulen data,
) => json.encode(data.toJson());

class ResponseModelResearchKonsulen {
  int? status;
  String? statusMessage;
  int? dataCount;
  List<ResponseModelData>? data;

  ResponseModelResearchKonsulen({
    this.status,
    this.statusMessage,
    this.dataCount,
    this.data,
  });

  factory ResponseModelResearchKonsulen.fromJson(Map<String, dynamic> json) =>
      ResponseModelResearchKonsulen(
        status: json["status"],
        statusMessage: json["statusMessage"],
        dataCount: json["dataCount"],
        data:
            json["data"] == null
                ? []
                : List<ResponseModelData>.from(
                  json["data"]!.map((x) => ResponseModelData.fromJson(x)),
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

class ResponseModelData {
  int? id;
  String? type;
  String? category;
  String? name;
  String? desc;

  ResponseModelData({this.id, this.type, this.category, this.name, this.desc});

  factory ResponseModelData.fromJson(Map<String, dynamic> json) =>
      ResponseModelData(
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
