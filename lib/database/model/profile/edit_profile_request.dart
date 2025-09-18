// lib/database/model/profile/edit_profile_request.dart
import 'package:dio/dio.dart';

class ProfileEditRequestModel {
  final String? name;
  final String? email;
  final String? alamat;
  final String? postalCode;
  final String? villageId;
  final String? districtId;
  final String? cityId;
  final String? provinceId;
  final String? noTelp;
  final String? nik;
  final String? nim;
  final String? tempatLahir;
  final String? tanggalLahir;

  /// avatar bisa berupa URL/path (String) ATAU file (MultipartFile)
  final String? avatar; // ex: "https://...." atau "/path/local.jpg"
  final MultipartFile? avatarFile; // kalau mau kirim multipart

  final String? jurusan;
  final String? universitasId;

  ProfileEditRequestModel({
    this.name,
    this.email,
    this.alamat,
    this.postalCode,
    this.villageId,
    this.districtId,
    this.cityId,
    this.provinceId,
    this.noTelp,
    this.nik,
    this.nim,
    this.tempatLahir,
    this.tanggalLahir,
    this.avatar,
    this.avatarFile,
    this.jurusan,
    this.universitasId,
  });

  Map<String, dynamic> toFormData() {
    final Map<String, dynamic> map = {};
    if (name != null) map['name'] = name;
    if (email != null) map['email'] = email;
    if (alamat != null) map['alamat'] = alamat;
    if (postalCode != null) map['postal_code'] = postalCode;
    if (villageId != null) map['village_id'] = villageId;
    if (districtId != null) map['district_id'] = districtId;
    if (cityId != null) map['city_id'] = cityId;
    if (provinceId != null) map['province_id'] = provinceId;
    if (noTelp != null) map['no_telp'] = noTelp;
    if (nik != null) map['nik'] = nik;
    if (nim != null) map['nim'] = nim;
    if (tempatLahir != null) map['tempat_lahir'] = tempatLahir;
    if (tanggalLahir != null) map['tanggal_lahir'] = tanggalLahir;

    // kirim salah satu: file kalau ada, kalau tidak pakai stringnya
    if (avatarFile != null) {
      map['avatar'] = avatarFile;
    } else if (avatar != null) {
      map['avatar'] = avatar;
    }

    if (jurusan != null) map['jurusan'] = jurusan;
    if (universitasId != null) map['universitas_id'] = universitasId;

    return map;
  }
}
