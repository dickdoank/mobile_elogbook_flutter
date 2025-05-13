import 'dart:convert';

class ProcedureResponseModel {
  int? status;
  String? statusMessage;
  int? dataCount;
  List<Data>? data;

  ProcedureResponseModel({
    this.status,
    this.statusMessage,
    this.dataCount,
    this.data
  });

  factory ProcedureResponseModel.fromRawJson(String str) => ProcedureResponseModel.fromJson(json.decode(str));
  String toRawJson() => json.encode(toJson());

  factory ProcedureResponseModel.fromJson(Map<String, dynamic> json) => ProcedureResponseModel(
    status: json['status'],
    statusMessage: json['statusMessage'],
    dataCount: json['dataCount'],
    data: json['data'] == null ? [] : List<Data>.from(json['data'].map((x) => Data.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    'statusMessage': statusMessage,
    'dataCount': dataCount,
    'data': data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };

  ProcedureResponseModel copyWith({
    int? status,
    String? statusMessage,
    int? dataCount,
    List<Data>? data
  }) => ProcedureResponseModel(
      status: status ?? this.status,
      statusMessage: statusMessage ?? this.statusMessage,
      dataCount: dataCount ?? this.dataCount,
      data: data ?? this.data
  );
}


class Data {
  int? id;
  String? nama;
  String? deskripsi;
  String? kategori;

  Data({
    this.id,
    this.nama,
    this.deskripsi,
    this.kategori
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));
  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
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

  Data copyWith({
    int? id,
    String? nama,
    String? deskripsi,
    String? kategori
  }) => Data(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      deskripsi: deskripsi ?? this.deskripsi,
      kategori: kategori ?? this.kategori
  );
}
