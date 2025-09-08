// To parse this JSON data, do
//
//     final residentPpdsDetailResponseModel = residentPpdsDetailResponseModelFromJson(jsonString);

import 'dart:convert';

ResidentPpdsDetailResponseModel residentPpdsDetailResponseModelFromJson(
  String str,
) => ResidentPpdsDetailResponseModel.fromJson(json.decode(str));

String residentPpdsDetailResponseModelToJson(
  ResidentPpdsDetailResponseModel data,
) => json.encode(data.toJson());

class ResidentPpdsDetailResponseModel {
  int? status;
  String? statusMessage;
  ResidentPpdsDetailResponseData? data;

  ResidentPpdsDetailResponseModel({this.status, this.statusMessage, this.data});

  factory ResidentPpdsDetailResponseModel.fromJson(Map<String, dynamic> json) =>
      ResidentPpdsDetailResponseModel(
        status: json["status"],
        statusMessage: json["statusMessage"],
        data:
            json["data"] == null
                ? null
                : ResidentPpdsDetailResponseData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "data": data?.toJson(),
  };
}

class ResidentPpdsDetailResponseData {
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
  dynamic provinceId;
  dynamic cityId;
  dynamic districtId;
  dynamic villageId;
  dynamic postalCode;
  dynamic alamat;
  dynamic statusAkademis;
  bool? isDeletable;
  User? user;

  ResidentPpdsDetailResponseData({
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
    this.provinceId,
    this.cityId,
    this.districtId,
    this.villageId,
    this.postalCode,
    this.alamat,
    this.statusAkademis,
    this.isDeletable,
    this.user,
  });

  factory ResidentPpdsDetailResponseData.fromJson(Map<String, dynamic> json) =>
      ResidentPpdsDetailResponseData(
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
        provinceId: json["province_id"],
        cityId: json["city_id"],
        districtId: json["district_id"],
        villageId: json["village_id"],
        postalCode: json["postal_code"],
        alamat: json["alamat"],
        statusAkademis: json["status_akademis"],
        isDeletable: json["is_deletable"],
        user: json["user"] == null ? null : User.fromJson(json["user"]),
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
    "province_id": provinceId,
    "city_id": cityId,
    "district_id": districtId,
    "village_id": villageId,
    "postal_code": postalCode,
    "alamat": alamat,
    "status_akademis": statusAkademis,
    "is_deletable": isDeletable,
    "user": user?.toJson(),
  };
}

class User {
  int? id;
  String? name;
  String? username;
  String? email;
  String? status;
  String? loginStatus;
  dynamic lastLogin;
  dynamic verificationAt;
  dynamic verificationCode;
  String? langId;
  DateTime? createdAt;
  DateTime? updatedAt;
  dynamic logoutTime;

  User({
    this.id,
    this.name,
    this.username,
    this.email,
    this.status,
    this.loginStatus,
    this.lastLogin,
    this.verificationAt,
    this.verificationCode,
    this.langId,
    this.createdAt,
    this.updatedAt,
    this.logoutTime,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"],
    name: json["name"],
    username: json["username"],
    email: json["email"],
    status: json["status"],
    loginStatus: json["login_status"],
    lastLogin: json["last_login"],
    verificationAt: json["verification_at"],
    verificationCode: json["verification_code"],
    langId: json["lang_id"],
    createdAt:
        json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt:
        json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    logoutTime: json["logout_time"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "username": username,
    "email": email,
    "status": status,
    "login_status": loginStatus,
    "last_login": lastLogin,
    "verification_at": verificationAt,
    "verification_code": verificationCode,
    "lang_id": langId,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "logout_time": logoutTime,
  };
}
