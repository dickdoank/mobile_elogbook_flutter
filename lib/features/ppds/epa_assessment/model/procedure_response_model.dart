import 'dart:convert';

class ProcedureResponseModel {
  int? status;
  String? statusMessage;
  int? dataCount;
  List<ProcedurLogData>? data;

  ProcedureResponseModel({
    this.status,
    this.statusMessage,
    this.dataCount,
    this.data,
  });

  factory ProcedureResponseModel.fromRawJson(String str) =>
      ProcedureResponseModel.fromJson(json.decode(str));
  String toRawJson() => json.encode(toJson());

  factory ProcedureResponseModel.fromJson(Map<String, dynamic> json) =>
      ProcedureResponseModel(
        status: json['status'],
        statusMessage: json['statusMessage'],
        dataCount: json['dataCount'],
        data:
            json['data'] == null
                ? []
                : List<ProcedurLogData>.from(
                  json['data'].map((x) => ProcedurLogData.fromJson(x)),
                ),
      );

  Map<String, dynamic> toJson() => {
    'status': status,
    'statusMessage': statusMessage,
    'dataCount': dataCount,
    'data':
        data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };

  ProcedureResponseModel copyWith({
    int? status,
    String? statusMessage,
    int? dataCount,
    List<ProcedurLogData>? data,
  }) => ProcedureResponseModel(
    status: status ?? this.status,
    statusMessage: statusMessage ?? this.statusMessage,
    dataCount: dataCount ?? this.dataCount,
    data: data ?? this.data,
  );
}

class ProcedurLogData {
  int? id;
  String? nama;
  String? deskripsi;
  String? kategori;

  ProcedurLogData({this.id, this.nama, this.deskripsi, this.kategori});

  factory ProcedurLogData.fromRawJson(String str) =>
      ProcedurLogData.fromJson(json.decode(str));
  String toRawJson() => json.encode(toJson());

  factory ProcedurLogData.fromJson(Map<String, dynamic> json) =>
      ProcedurLogData(
        id: json['id'],
        nama: json['nama'],
        deskripsi: json['deskripsi'],
        kategori: json['kategori'],
      );

  Map<String, dynamic> toJson() => {
    'id': id,
    'nama': nama,
    'deskripsi': deskripsi,
    'kategori': kategori,
  };

  ProcedurLogData copyWith({
    int? id,
    String? nama,
    String? deskripsi,
    String? kategori,
  }) => ProcedurLogData(
    id: id ?? this.id,
    nama: nama ?? this.nama,
    deskripsi: deskripsi ?? this.deskripsi,
    kategori: kategori ?? this.kategori,
  );
}
