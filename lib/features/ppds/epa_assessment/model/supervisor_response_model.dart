// To parse this JSON data, do
//
//     final supervisorResponseModel = supervisorResponseModelFromJson(jsonString);

import 'dart:convert';

SupervisorResponseModel supervisorResponseModelFromJson(String str) =>
    SupervisorResponseModel.fromJson(json.decode(str));

String supervisorResponseModelToJson(SupervisorResponseModel data) =>
    json.encode(data.toJson());

///Request
class SupervisorResponseModel {
  List<SupervisorData> data;
  int dataCount;
  int status;
  String statusMessage;

  SupervisorResponseModel({
    required this.data,
    required this.dataCount,
    required this.status,
    required this.statusMessage,
  });

  SupervisorResponseModel copyWith({
    List<SupervisorData>? data,
    int? dataCount,
    int? status,
    String? statusMessage,
  }) => SupervisorResponseModel(
    data: data ?? this.data,
    dataCount: dataCount ?? this.dataCount,
    status: status ?? this.status,
    statusMessage: statusMessage ?? this.statusMessage,
  );

  factory SupervisorResponseModel.fromJson(Map<String, dynamic> json) =>
      SupervisorResponseModel(
        data: List<SupervisorData>.from(
          json["data"].map((x) => SupervisorData.fromJson(x)),
        ),
        dataCount: json["dataCount"],
        status: json["status"],
        statusMessage: json["statusMessage"],
      );

  Map<String, dynamic> toJson() => {
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
    "dataCount": dataCount,
    "status": status,
    "statusMessage": statusMessage,
  };
}

class SupervisorData {
  String? alamat;
  String avatar;
  String? cityId;
  String? districtId;
  int id;
  String kode;
  String kodeBpjs;
  String lulusan;
  String nama;
  String nik;
  String nip;
  dynamic noTelp;
  String? postalCode;
  String? provinceId;
  String spesialisasi;
  String updatedAt;
  String userId;
  String? villageId;

  SupervisorData({
    required this.alamat,
    required this.avatar,
    required this.cityId,
    required this.districtId,
    required this.id,
    required this.kode,
    required this.kodeBpjs,
    required this.lulusan,
    required this.nama,
    required this.nik,
    required this.nip,
    required this.noTelp,
    required this.postalCode,
    required this.provinceId,
    required this.spesialisasi,
    required this.updatedAt,
    required this.userId,
    required this.villageId,
  });

  SupervisorData copyWith({
    String? alamat,
    String? avatar,
    String? cityId,
    String? districtId,
    int? id,
    String? kode,
    String? kodeBpjs,
    String? lulusan,
    String? nama,
    String? nik,
    String? nip,
    dynamic noTelp,
    String? postalCode,
    String? provinceId,
    String? spesialisasi,
    String? updatedAt,
    String? userId,
    String? villageId,
  }) => SupervisorData(
    alamat: alamat ?? this.alamat,
    avatar: avatar ?? this.avatar,
    cityId: cityId ?? this.cityId,
    districtId: districtId ?? this.districtId,
    id: id ?? this.id,
    kode: kode ?? this.kode,
    kodeBpjs: kodeBpjs ?? this.kodeBpjs,
    lulusan: lulusan ?? this.lulusan,
    nama: nama ?? this.nama,
    nik: nik ?? this.nik,
    nip: nip ?? this.nip,
    noTelp: noTelp ?? this.noTelp,
    postalCode: postalCode ?? this.postalCode,
    provinceId: provinceId ?? this.provinceId,
    spesialisasi: spesialisasi ?? this.spesialisasi,
    updatedAt: updatedAt ?? this.updatedAt,
    userId: userId ?? this.userId,
    villageId: villageId ?? this.villageId,
  );

  factory SupervisorData.fromJson(Map<String, dynamic> json) => SupervisorData(
    alamat: json["alamat"],
    avatar: json["avatar"],
    cityId: json["city_id"],
    districtId: json["district_id"],
    id: json["id"],
    kode: json["kode"],
    kodeBpjs: json["kode_bpjs"],
    lulusan: json["lulusan"],
    nama: json["nama"],
    nik: json["nik"],
    nip: json["nip"],
    noTelp: json["no_telp"],
    postalCode: json["postal_code"],
    provinceId: json["province_id"],
    spesialisasi: json["spesialisasi"],
    updatedAt: json["updated_at"],
    userId: json["user_id"],
    villageId: json["village_id"],
  );

  Map<String, dynamic> toJson() => {
    "alamat": alamat,
    "avatar": avatar,
    "city_id": cityId,
    "district_id": districtId,
    "id": id,
    "kode": kode,
    "kode_bpjs": kodeBpjs,
    "lulusan": lulusan,
    "nama": nama,
    "nik": nik,
    "nip": nip,
    "no_telp": noTelp,
    "postal_code": postalCode,
    "province_id": provinceId,
    "spesialisasi": spesialisasi,
    "updated_at": updatedAt,
    "user_id": userId,
    "village_id": villageId,
  };
}
