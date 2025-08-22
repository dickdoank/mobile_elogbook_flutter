// To parse this JSON data, do
//
//     final patientTypeResponseModel = patientTypeResponseModelFromJson(jsonString);

import 'dart:convert';

PatientTypeResponseModel patientTypeResponseModelFromJson(String str) =>
    PatientTypeResponseModel.fromJson(json.decode(str));

String patientTypeResponseModelToJson(PatientTypeResponseModel data) =>
    json.encode(data.toJson());

class PatientTypeResponseModel {
  int status;
  String statusMessage;
  int dataCount;
  List<PatientTypeResponseData> data;

  PatientTypeResponseModel({
    required this.status,
    required this.statusMessage,
    required this.dataCount,
    required this.data,
  });

  factory PatientTypeResponseModel.fromJson(Map<String, dynamic> json) =>
      PatientTypeResponseModel(
        status: json["status"],
        statusMessage: json["statusMessage"],
        dataCount: json["dataCount"],
        data: List<PatientTypeResponseData>.from(
          json["data"].map((x) => PatientTypeResponseData.fromJson(x)),
        ),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "dataCount": dataCount,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class PatientTypeResponseData {
  int id;
  String name;
  String desc;

  PatientTypeResponseData({
    required this.id,
    required this.name,
    required this.desc,
  });

  factory PatientTypeResponseData.fromJson(Map<String, dynamic> json) =>
      PatientTypeResponseData(
        id: json["id"],
        name: json["name"],
        desc: json["desc"],
      );

  Map<String, dynamic> toJson() => {"id": id, "name": name, "desc": desc};
}
