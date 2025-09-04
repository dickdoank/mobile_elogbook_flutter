// To parse this JSON data, do
//
//     final residentPpdsResponseModel = residentPpdsResponseModelFromJson(jsonString);

import 'dart:convert';

ResidentPpdsResponseModel residentPpdsResponseModelFromJson(String str) =>
    ResidentPpdsResponseModel.fromJson(json.decode(str));

String residentPpdsResponseModelToJson(ResidentPpdsResponseModel data) =>
    json.encode(data.toJson());

class ResidentPpdsResponseModel {
  int? status;
  String? statusMessage;
  int? dataCount;
  List<ResidentPpdsModelResponseData>? data;

  ResidentPpdsResponseModel({
    this.status,
    this.statusMessage,
    this.dataCount,
    this.data,
  });

  factory ResidentPpdsResponseModel.fromJson(Map<String, dynamic> json) =>
      ResidentPpdsResponseModel(
        status: json["status"],
        statusMessage: json["statusMessage"],
        dataCount: json["dataCount"],
        data:
            json["data"] == null
                ? []
                : List<ResidentPpdsModelResponseData>.from(
                  json["data"]!.map(
                    (x) => ResidentPpdsModelResponseData.fromJson(x),
                  ),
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

class ResidentPpdsModelResponseData {
  int? id;
  String? userId;
  String? universitasId;
  String? nama;
  String? nik;
  String? nim;
  String? tempatLahir;
  String? jenisKelamin;
  DateTime? tanggalLahir;
  String? noTelp;
  String? tahunAngkatan;
  String? avatar;
  String? jurusan;
  DateTime? updatedAt;
  dynamic provinceId;
  dynamic cityId;
  dynamic districtId;
  dynamic villageId;
  dynamic postalCode;
  dynamic alamat;
  dynamic statusAkademis;

  ResidentPpdsModelResponseData({
    this.id,
    this.userId,
    this.universitasId,
    this.nama,
    this.nik,
    this.nim,
    this.tempatLahir,
    this.jenisKelamin,
    this.tanggalLahir,
    this.noTelp,
    this.tahunAngkatan,
    this.avatar,
    this.jurusan,
    this.updatedAt,
    this.provinceId,
    this.cityId,
    this.districtId,
    this.villageId,
    this.postalCode,
    this.alamat,
    this.statusAkademis,
  });

  factory ResidentPpdsModelResponseData.fromJson(Map<String, dynamic> json) =>
      ResidentPpdsModelResponseData(
        id: json["id"],
        userId: json["user_id"],
        universitasId: json["universitas_id"],
        nama: json["nama"],
        nik: json["nik"],
        nim: json["nim"],
        tempatLahir: json["tempat_lahir"],
        jenisKelamin: json["jenis_kelamin"],
        tanggalLahir:
            json["tanggal_lahir"] == null
                ? null
                : DateTime.parse(json["tanggal_lahir"]),
        noTelp: json["no_telp"],
        tahunAngkatan: json["tahun_angkatan"],
        avatar: json["avatar"],
        jurusan: json["jurusan"],
        updatedAt:
            json["updated_at"] == null
                ? null
                : DateTime.parse(json["updated_at"]),
        provinceId: json["province_id"],
        cityId: json["city_id"],
        districtId: json["district_id"],
        villageId: json["village_id"],
        postalCode: json["postal_code"],
        alamat: json["alamat"],
        statusAkademis: json["status_akademis"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "universitas_id": universitasId,
    "nama": nama,
    "nik": nik,
    "nim": nim,
    "tempat_lahir": tempatLahir,
    "jenis_kelamin": jenisKelamin,
    "tanggal_lahir":
        "${tanggalLahir!.year.toString().padLeft(4, '0')}-${tanggalLahir!.month.toString().padLeft(2, '0')}-${tanggalLahir!.day.toString().padLeft(2, '0')}",
    "no_telp": noTelp,
    "tahun_angkatan": tahunAngkatan,
    "avatar": avatar,
    "jurusan": jurusan,
    "updated_at": updatedAt?.toIso8601String(),
    "province_id": provinceId,
    "city_id": cityId,
    "district_id": districtId,
    "village_id": villageId,
    "postal_code": postalCode,
    "alamat": alamat,
    "status_akademis": statusAkademis,
  };
}
