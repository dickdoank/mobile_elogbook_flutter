// To parse this JSON data, do
//
//     final mahasiswaProfileResponseModel = mahasiswaProfileResponseModelFromJson(jsonString);

import 'dart:convert';

MahasiswaProfileResponseModel mahasiswaProfileResponseModelFromJson(
  String str,
) => MahasiswaProfileResponseModel.fromJson(json.decode(str));

String mahasiswaProfileResponseModelToJson(
  MahasiswaProfileResponseModel data,
) => json.encode(data.toJson());

///Request
class MahasiswaProfileResponseModel {
  Data data;
  int status;
  String statusMessage;

  MahasiswaProfileResponseModel({
    required this.data,
    required this.status,
    required this.statusMessage,
  });

  MahasiswaProfileResponseModel copyWith({
    Data? data,
    int? status,
    String? statusMessage,
  }) => MahasiswaProfileResponseModel(
    data: data ?? this.data,
    status: status ?? this.status,
    statusMessage: statusMessage ?? this.statusMessage,
  );

  factory MahasiswaProfileResponseModel.fromJson(Map<String, dynamic> json) =>
      MahasiswaProfileResponseModel(
        data: Data.fromJson(json["data"]),
        status: json["status"],
        statusMessage: json["statusMessage"],
      );

  Map<String, dynamic> toJson() => {
    "data": data.toJson(),
    "status": status,
    "statusMessage": statusMessage,
  };
}

class Data {
  String createdAt;
  String email;
  int id;
  String langId;
  String lastLogin;
  String loginStatus;
  dynamic logoutTime;
  Mahasiswa mahasiswa;
  String name;
  String status;
  String updatedAt;
  String username;
  dynamic verificationAt;
  dynamic verificationCode;

  Data({
    required this.createdAt,
    required this.email,
    required this.id,
    required this.langId,
    required this.lastLogin,
    required this.loginStatus,
    required this.logoutTime,
    required this.mahasiswa,
    required this.name,
    required this.status,
    required this.updatedAt,
    required this.username,
    required this.verificationAt,
    required this.verificationCode,
  });

  Data copyWith({
    String? createdAt,
    String? email,
    int? id,
    String? langId,
    String? lastLogin,
    String? loginStatus,
    dynamic logoutTime,
    Mahasiswa? mahasiswa,
    String? name,
    String? status,
    String? updatedAt,
    String? username,
    dynamic verificationAt,
    dynamic verificationCode,
  }) => Data(
    createdAt: createdAt ?? this.createdAt,
    email: email ?? this.email,
    id: id ?? this.id,
    langId: langId ?? this.langId,
    lastLogin: lastLogin ?? this.lastLogin,
    loginStatus: loginStatus ?? this.loginStatus,
    logoutTime: logoutTime ?? this.logoutTime,
    mahasiswa: mahasiswa ?? this.mahasiswa,
    name: name ?? this.name,
    status: status ?? this.status,
    updatedAt: updatedAt ?? this.updatedAt,
    username: username ?? this.username,
    verificationAt: verificationAt ?? this.verificationAt,
    verificationCode: verificationCode ?? this.verificationCode,
  );

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    createdAt: json["created_at"],
    email: json["email"],
    id: json["id"],
    langId: json["lang_id"],
    lastLogin: json["last_login"],
    loginStatus: json["login_status"],
    logoutTime: json["logout_time"],
    mahasiswa: Mahasiswa.fromJson(json["mahasiswa"]),
    name: json["name"],
    status: json["status"],
    updatedAt: json["updated_at"],
    username: json["username"],
    verificationAt: json["verification_at"],
    verificationCode: json["verification_code"],
  );

  Map<String, dynamic> toJson() => {
    "created_at": createdAt,
    "email": email,
    "id": id,
    "lang_id": langId,
    "last_login": lastLogin,
    "login_status": loginStatus,
    "logout_time": logoutTime,
    "mahasiswa": mahasiswa.toJson(),
    "name": name,
    "status": status,
    "updated_at": updatedAt,
    "username": username,
    "verification_at": verificationAt,
    "verification_code": verificationCode,
  };
}

class Mahasiswa {
  String? alamat;
  String? avatar;
  dynamic cityId;
  dynamic districtId;
  int? id;
  String? jenisKelamin;
  dynamic jurusan;
  String? nama;
  String? nik;
  String? nim;
  String? noTelp;
  dynamic postalCode;
  dynamic provinceId;
  dynamic statusAkademis;
  String? tahunAngkatan;
  String? tanggalLahir;
  String? tempatLahir;
  Universitas? universitas;
  String? universitasId;
  String? userId;
  dynamic villageId;

  Mahasiswa({
    this.alamat,
    this.avatar,
    this.cityId,
    this.districtId,
    this.id,
    this.jenisKelamin,
    this.jurusan,
    this.nama,
    this.nik,
    this.nim,
    this.noTelp,
    this.postalCode,
    this.provinceId,
    this.statusAkademis,
    this.tahunAngkatan,
    this.tanggalLahir,
    this.tempatLahir,
    this.universitas,
    this.universitasId,
    this.userId,
    this.villageId,
  });

  Mahasiswa copyWith({
    String? alamat,
    dynamic avatar,
    dynamic cityId,
    dynamic districtId,
    int? id,
    String? jenisKelamin,
    dynamic jurusan,
    String? nama,
    String? nik,
    String? nim,
    String? noTelp,
    dynamic postalCode,
    dynamic provinceId,
    dynamic statusAkademis,
    String? tahunAngkatan,
    String? tanggalLahir,
    String? tempatLahir,
    Universitas? universitas,
    String? universitasId,
    String? userId,
    dynamic villageId,
  }) => Mahasiswa(
    alamat: alamat ?? this.alamat,
    avatar: avatar ?? this.avatar,
    cityId: cityId ?? this.cityId,
    districtId: districtId ?? this.districtId,
    id: id ?? this.id,
    jenisKelamin: jenisKelamin ?? this.jenisKelamin,
    jurusan: jurusan ?? this.jurusan,
    nama: nama ?? this.nama,
    nik: nik ?? this.nik,
    nim: nim ?? this.nim,
    noTelp: noTelp ?? this.noTelp,
    postalCode: postalCode ?? this.postalCode,
    provinceId: provinceId ?? this.provinceId,
    statusAkademis: statusAkademis ?? this.statusAkademis,
    tahunAngkatan: tahunAngkatan ?? this.tahunAngkatan,
    tanggalLahir: tanggalLahir ?? this.tanggalLahir,
    tempatLahir: tempatLahir ?? this.tempatLahir,
    universitas: universitas ?? this.universitas,
    universitasId: universitasId ?? this.universitasId,
    userId: userId ?? this.userId,
    villageId: villageId ?? this.villageId,
  );

  factory Mahasiswa.fromJson(Map<String, dynamic> json) => Mahasiswa(
    alamat: json["alamat"],
    avatar: json["avatar"],
    cityId: json["city_id"],
    districtId: json["district_id"],
    id: json["id"],
    jenisKelamin: json["jenis_kelamin"],
    jurusan: json["jurusan"],
    nama: json["nama"],
    nik: json["nik"],
    nim: json["nim"],
    noTelp: json["no_telp"],
    postalCode: json["postal_code"],
    provinceId: json["province_id"],
    statusAkademis: json["status_akademis"],
    tahunAngkatan: json["tahun_angkatan"],
    tanggalLahir: json["tanggal_lahir"],
    tempatLahir: json["tempat_lahir"],
    universitas:
        json["universitas"] != null
            ? Universitas.fromJson(json["universitas"])
            : null,
    universitasId: json["universitas_id"],
    userId: json["user_id"],
    villageId: json["village_id"],
  );

  Map<String, dynamic> toJson() => {
    "alamat": alamat,
    "avatar": avatar,
    "city_id": cityId,
    "district_id": districtId,
    "id": id,
    "jenis_kelamin": jenisKelamin,
    "jurusan": jurusan,
    "nama": nama,
    "nik": nik,
    "nim": nim,
    "no_telp": noTelp,
    "postal_code": postalCode,
    "province_id": provinceId,
    "status_akademis": statusAkademis,
    "tahun_angkatan": tahunAngkatan,
    "tanggal_lahir": tanggalLahir,
    "tempat_lahir": tempatLahir,
    "universitas": universitas?.toJson(),
    "universitas_id": universitasId,
    "user_id": userId,
    "village_id": villageId,
  };
}

class Universitas {
  String? alamat;
  String? cityId;
  String? deskripsi;
  String? districtId;
  String? email;
  int? id;
  String? logo;
  String? nama;
  String? noTelp;
  String? postalCode;
  String? provinceId;
  String? slug;
  String? userId;
  String? villageId;
  String? website;

  Universitas({
    this.alamat,
    this.cityId,
    this.deskripsi,
    this.districtId,
    this.email,
    this.id,
    this.logo,
    this.nama,
    this.noTelp,
    this.postalCode,
    this.provinceId,
    this.slug,
    this.userId,
    this.villageId,
    this.website,
  });

  Universitas copyWith({
    String? alamat,
    String? cityId,
    String? deskripsi,
    String? districtId,
    String? email,
    int? id,
    String? logo,
    String? nama,
    String? noTelp,
    String? postalCode,
    String? provinceId,
    String? slug,
    String? userId,
    String? villageId,
    String? website,
  }) => Universitas(
    alamat: alamat ?? this.alamat,
    cityId: cityId ?? this.cityId,
    deskripsi: deskripsi ?? this.deskripsi,
    districtId: districtId ?? this.districtId,
    email: email ?? this.email,
    id: id ?? this.id,
    logo: logo ?? this.logo,
    nama: nama ?? this.nama,
    noTelp: noTelp ?? this.noTelp,
    postalCode: postalCode ?? this.postalCode,
    provinceId: provinceId ?? this.provinceId,
    slug: slug ?? this.slug,
    userId: userId ?? this.userId,
    villageId: villageId ?? this.villageId,
    website: website ?? this.website,
  );

  factory Universitas.fromJson(Map<String, dynamic> json) => Universitas(
    alamat: json["alamat"],
    cityId: json["city_id"],
    deskripsi: json["deskripsi"],
    districtId: json["district_id"],
    email: json["email"],
    id: json["id"],
    logo: json["logo"],
    nama: json["nama"],
    noTelp: json["no_telp"],
    postalCode: json["postal_code"],
    provinceId: json["province_id"],
    slug: json["slug"],
    userId: json["user_id"],
    villageId: json["village_id"],
    website: json["website"],
  );

  Map<String, dynamic> toJson() => {
    "alamat": alamat,
    "city_id": cityId,
    "deskripsi": deskripsi,
    "district_id": districtId,
    "email": email,
    "id": id,
    "logo": logo,
    "nama": nama,
    "no_telp": noTelp,
    "postal_code": postalCode,
    "province_id": provinceId,
    "slug": slug,
    "user_id": userId,
    "village_id": villageId,
    "website": website,
  };
}
