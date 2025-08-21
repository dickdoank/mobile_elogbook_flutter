// To parse this JSON data, do
//
//     final konsulenResponse = konsulenResponseFromJson(jsonString);

import 'dart:convert';

KonsulenResponseModel konsulenResponseFromJson(String str) =>
    KonsulenResponseModel.fromJson(json.decode(str));

String konsulenResponseToJson(KonsulenResponseModel data) =>
    json.encode(data.toJson());

class KonsulenResponseModel {
  int status;
  String statusMessage;
  int dataCount;
  List<DataKonsulenResponse> data;

  KonsulenResponseModel({
    required this.status,
    required this.statusMessage,
    required this.dataCount,
    required this.data,
  });

  factory KonsulenResponseModel.fromJson(Map<String, dynamic> json) =>
      KonsulenResponseModel(
        status: json["status"],
        statusMessage: json["statusMessage"],
        dataCount: json["dataCount"],
        data: List<DataKonsulenResponse>.from(
          json["data"].map((x) => DataKonsulenResponse.fromJson(x)),
        ),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "dataCount": dataCount,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class DataKonsulenResponse {
  int id;
  String nama;
  String kode;
  String kodeBpjs;
  String lulusan;
  String spesialisasi;
  String avatar;
  String? nik;
  String nip;
  String userId;
  String alamat;
  String? postalCode;
  String? villageId;
  String? districtId;
  String? cityId;
  String? provinceId;
  dynamic noTelp;

  DataKonsulenResponse({
    required this.id,
    required this.nama,
    required this.kode,
    required this.kodeBpjs,
    required this.lulusan,
    required this.spesialisasi,
    required this.avatar,
    required this.nik,
    required this.nip,
    required this.userId,
    required this.alamat,
    required this.postalCode,
    required this.villageId,
    required this.districtId,
    required this.cityId,
    required this.provinceId,
    required this.noTelp,
  });

  factory DataKonsulenResponse.fromJson(Map<String, dynamic> json) =>
      DataKonsulenResponse(
        id: json["id"],
        nama: json["nama"],
        kode: json["kode"],
        kodeBpjs: json["kode_bpjs"],
        lulusan: json["lulusan"],
        spesialisasi: json["spesialisasi"],
        avatar: json["avatar"],
        nik: json["nik"],
        nip: json["nip"],
        userId: json["user_id"],
        alamat: json["alamat"],
        postalCode: json["postal_code"],
        villageId: json["village_id"],
        districtId: json["district_id"],
        cityId: json["city_id"],
        provinceId: json["province_id"],
        noTelp: json["no_telp"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "nama": nama,
    "kode": kode,
    "kode_bpjs": kodeBpjs,
    "lulusan": lulusan,
    "spesialisasi": spesialisasi,
    "avatar": avatar,
    "nik": nik,
    "nip": nip,
    "user_id": userId,
    "alamat": alamat,
    "postal_code": postalCode,
    "village_id": villageId,
    "district_id": districtId,
    "city_id": cityId,
    "province_id": provinceId,
    "no_telp": noTelp,
  };
}
