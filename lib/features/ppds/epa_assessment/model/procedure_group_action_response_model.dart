// To parse this JSON data, do
//
//     final procedureGroupAction = procedureGroupActionFromJson(jsonString);

import 'dart:convert';

ProcedureGroupActionResponseModel procedureGroupActionFromJson(String str) =>
    ProcedureGroupActionResponseModel.fromJson(json.decode(str));

String procedureGroupActionToJson(ProcedureGroupActionResponseModel data) =>
    json.encode(data.toJson());

class ProcedureGroupActionResponseModel {
  int status;
  String statusMessage;
  int dataCount;
  List<DataProcedureGroup> data;

  ProcedureGroupActionResponseModel({
    required this.status,
    required this.statusMessage,
    required this.dataCount,
    required this.data,
  });

  factory ProcedureGroupActionResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => ProcedureGroupActionResponseModel(
    status: json["status"],
    statusMessage: json["statusMessage"],
    dataCount: json["dataCount"],
    data: List<DataProcedureGroup>.from(
      json["data"].map((x) => DataProcedureGroup.fromJson(x)),
    ),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "dataCount": dataCount,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class DataProcedureGroup {
  int id;
  String nama;
  String image;
  List<ProcedureAction> tindakan;

  DataProcedureGroup({
    required this.id,
    required this.nama,
    required this.image,
    required this.tindakan,
  });

  factory DataProcedureGroup.fromJson(Map<String, dynamic> json) =>
      DataProcedureGroup(
        id: json["id"],
        nama: json["nama"],
        image: json["image"],
        tindakan: List<ProcedureAction>.from(
          json["tindakan"].map((x) => ProcedureAction.fromJson(x)),
        ),
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "nama": nama,
    "image": image,
    "tindakan": List<dynamic>.from(tindakan.map((x) => x.toJson())),
  };
}

class ProcedureAction {
  int id;
  String nama;
  String deskripsi;
  String groupId;

  ProcedureAction({
    required this.id,
    required this.nama,
    required this.deskripsi,
    required this.groupId,
  });

  factory ProcedureAction.fromJson(Map<String, dynamic> json) =>
      ProcedureAction(
        id: json["id"],
        nama: json["nama"],
        deskripsi: json["deskripsi"],
        groupId: json["group_id"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "nama": nama,
    "deskripsi": deskripsi,
    "group_id": groupId,
  };
}
