// To parse this JSON data, do
//
//     final konsulenProfileResponseModel = konsulenProfileResponseModelFromJson(jsonString);

import 'dart:convert';

KonsulenProfileResponseModel konsulenProfileResponseModelFromJson(String str) =>
    KonsulenProfileResponseModel.fromJson(json.decode(str));

String konsulenProfileResponseModelToJson(KonsulenProfileResponseModel data) =>
    json.encode(data.toJson());

///Request
class KonsulenProfileResponseModel {
  Data data;
  int status;
  String statusMessage;

  KonsulenProfileResponseModel({
    required this.data,
    required this.status,
    required this.statusMessage,
  });

  KonsulenProfileResponseModel copyWith({
    Data? data,
    int? status,
    String? statusMessage,
  }) => KonsulenProfileResponseModel(
    data: data ?? this.data,
    status: status ?? this.status,
    statusMessage: statusMessage ?? this.statusMessage,
  );

  factory KonsulenProfileResponseModel.fromJson(Map<String, dynamic> json) =>
      KonsulenProfileResponseModel(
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
  Konsulen konsulen;
  String langId;
  String lastLogin;
  String loginStatus;
  dynamic logoutTime;
  String name;
  String status;
  String updatedAt;
  String username;
  dynamic verificationAt;
  String verificationCode;

  Data({
    required this.createdAt,
    required this.email,
    required this.id,
    required this.konsulen,
    required this.langId,
    required this.lastLogin,
    required this.loginStatus,
    required this.logoutTime,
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
    Konsulen? konsulen,
    String? langId,
    String? lastLogin,
    String? loginStatus,
    dynamic logoutTime,
    String? name,
    String? status,
    String? updatedAt,
    String? username,
    dynamic verificationAt,
    String? verificationCode,
  }) => Data(
    createdAt: createdAt ?? this.createdAt,
    email: email ?? this.email,
    id: id ?? this.id,
    konsulen: konsulen ?? this.konsulen,
    langId: langId ?? this.langId,
    lastLogin: lastLogin ?? this.lastLogin,
    loginStatus: loginStatus ?? this.loginStatus,
    logoutTime: logoutTime ?? this.logoutTime,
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
    konsulen: Konsulen.fromJson(json["konsulen"]),
    langId: json["lang_id"],
    lastLogin: json["last_login"],
    loginStatus: json["login_status"],
    logoutTime: json["logout_time"],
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
    "konsulen": konsulen.toJson(),
    "lang_id": langId,
    "last_login": lastLogin,
    "login_status": loginStatus,
    "logout_time": logoutTime,
    "name": name,
    "status": status,
    "updated_at": updatedAt,
    "username": username,
    "verification_at": verificationAt,
    "verification_code": verificationCode,
  };
}

class Konsulen {
  dynamic alamat;
  String avatar;
  dynamic cityId;
  dynamic districtId;
  int id;
  String kode;
  String kodeBpjs;
  String lulusan;
  String nama;
  String nik;
  String nip;
  dynamic noTelp;
  dynamic postalCode;
  dynamic provinceId;
  String spesialisasi;
  Universita? universitas;
  String userId;
  dynamic villageId;

  Konsulen({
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
    required this.universitas,
    required this.userId,
    required this.villageId,
  });

  Konsulen copyWith({
    dynamic alamat,
    String? avatar,
    dynamic cityId,
    dynamic districtId,
    int? id,
    String? kode,
    String? kodeBpjs,
    String? lulusan,
    String? nama,
    String? nik,
    String? nip,
    dynamic noTelp,
    dynamic postalCode,
    dynamic provinceId,
    String? spesialisasi,
    Universita? universitas,
    String? userId,
    dynamic villageId,
  }) => Konsulen(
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
    universitas: universitas ?? this.universitas,
    userId: userId ?? this.userId,
    villageId: villageId ?? this.villageId,
  );

  factory Konsulen.fromJson(Map<String, dynamic> json) => Konsulen(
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
    universitas:
        json["universitas"] != null
            ? Universita.fromJson(json["universitas"])
            : null,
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
    "universitas": universitas?.toJson(),
    "user_id": userId,
    "village_id": villageId,
  };
}

class Universita {
  String alamat;
  String cityId;
  String deskripsi;
  Details details;
  String districtId;
  String email;
  int id;
  String logo;
  String nama;
  String noTelp;
  String postalCode;
  String provinceId;
  String slug;
  String userId;
  String villageId;
  String website;

  Universita({
    required this.alamat,
    required this.cityId,
    required this.deskripsi,
    required this.details,
    required this.districtId,
    required this.email,
    required this.id,
    required this.logo,
    required this.nama,
    required this.noTelp,
    required this.postalCode,
    required this.provinceId,
    required this.slug,
    required this.userId,
    required this.villageId,
    required this.website,
  });

  Universita copyWith({
    String? alamat,
    String? cityId,
    String? deskripsi,
    Details? details,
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
  }) => Universita(
    alamat: alamat ?? this.alamat,
    cityId: cityId ?? this.cityId,
    deskripsi: deskripsi ?? this.deskripsi,
    details: details ?? this.details,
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

  factory Universita.fromJson(Map<String, dynamic> json) => Universita(
    alamat: json["alamat"],
    cityId: json["city_id"],
    deskripsi: json["deskripsi"],
    details: Details.fromJson(json["details"]),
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
    "details": details.toJson(),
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

class Details {
  String konsulenId;
  String universitasId;

  Details({required this.konsulenId, required this.universitasId});

  Details copyWith({String? konsulenId, String? universitasId}) => Details(
    konsulenId: konsulenId ?? this.konsulenId,
    universitasId: universitasId ?? this.universitasId,
  );

  factory Details.fromJson(Map<String, dynamic> json) => Details(
    konsulenId: json["konsulen_id"],
    universitasId: json["universitas_id"],
  );

  Map<String, dynamic> toJson() => {
    "konsulen_id": konsulenId,
    "universitas_id": universitasId,
  };
}
