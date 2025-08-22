// To parse this JSON data, do
//
//     final locationResponseModel = locationResponseModelFromJson(jsonString);

import 'dart:convert';

LocationResponseModel locationResponseModelFromJson(String str) =>
    LocationResponseModel.fromJson(json.decode(str));

String locationResponseModelToJson(LocationResponseModel data) =>
    json.encode(data.toJson());

class LocationResponseModel {
  int status;
  String statusMessage;
  int dataCount;
  List<LocationResponseData> data;

  LocationResponseModel({
    required this.status,
    required this.statusMessage,
    required this.dataCount,
    required this.data,
  });

  factory LocationResponseModel.fromJson(Map<String, dynamic> json) =>
      LocationResponseModel(
        status: json["status"],
        statusMessage: json["statusMessage"],
        dataCount: json["dataCount"],
        data: List<LocationResponseData>.from(
          json["data"].map((x) => LocationResponseData.fromJson(x)),
        ),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "dataCount": dataCount,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class LocationResponseData {
  int id;
  String name;
  String desc;

  LocationResponseData({
    required this.id,
    required this.name,
    required this.desc,
  });

  factory LocationResponseData.fromJson(Map<String, dynamic> json) =>
      LocationResponseData(
        id: json["id"],
        name: json["name"],
        desc: json["desc"],
      );

  Map<String, dynamic> toJson() => {"id": id, "name": name, "desc": desc};
}
