// To parse this JSON data, do
//
//     final teachingStaffDetail = teachingStaffDetailFromJson(jsonString);

import 'dart:convert';

TeachingStaffDetailResponseModel teachingStaffDetailFromJson(String str) =>
    TeachingStaffDetailResponseModel.fromJson(json.decode(str));

String teachingStaffDetailToJson(TeachingStaffDetailResponseModel data) =>
    json.encode(data.toJson());

class TeachingStaffDetailResponseModel {
  int? status;
  String? statusMessage;
  TeachingStaffDetailDataResponse? data;

  TeachingStaffDetailResponseModel({
    this.status,
    this.statusMessage,
    this.data,
  });

  factory TeachingStaffDetailResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => TeachingStaffDetailResponseModel(
    status: json["status"],
    statusMessage: json["statusMessage"],
    data:
        json["data"] == null
            ? null
            : TeachingStaffDetailDataResponse.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "data": data?.toJson(),
  };
}

class TeachingStaffDetailDataResponse {
  int? id;
  String? nama;
  dynamic kode;
  dynamic kodeBpjs;
  dynamic lulusan;
  dynamic spesialisasi;
  dynamic avatar;
  dynamic nik;
  dynamic nip;
  String? userId;
  String? alamat;
  dynamic postalCode;
  dynamic villageId;
  dynamic districtId;
  dynamic cityId;
  dynamic provinceId;
  dynamic noTelp;
  bool? isDeletable;
  User? user;
  List<Universita>? universitas;
  List<dynamic>? pelatihanMahasiswa;
  List<dynamic>? praktikRatings;
  List<RumahSakit>? rumahSakits;
  dynamic province;
  dynamic city;
  dynamic district;
  dynamic village;
  List<dynamic>? levelOfComplexityUjian;
  List<dynamic>? penilaianEtikaMahasiswa;

  TeachingStaffDetailDataResponse({
    this.id,
    this.nama,
    this.kode,
    this.kodeBpjs,
    this.lulusan,
    this.spesialisasi,
    this.avatar,
    this.nik,
    this.nip,
    this.userId,
    this.alamat,
    this.postalCode,
    this.villageId,
    this.districtId,
    this.cityId,
    this.provinceId,
    this.noTelp,
    this.isDeletable,
    this.user,
    this.universitas,
    this.pelatihanMahasiswa,
    this.praktikRatings,
    this.rumahSakits,
    this.province,
    this.city,
    this.district,
    this.village,
    this.levelOfComplexityUjian,
    this.penilaianEtikaMahasiswa,
  });

  factory TeachingStaffDetailDataResponse.fromJson(Map<String, dynamic> json) =>
      TeachingStaffDetailDataResponse(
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
        isDeletable: json["is_deletable"],
        user: json["user"] == null ? null : User.fromJson(json["user"]),
        universitas:
            json["universitas"] == null
                ? []
                : List<Universita>.from(
                  json["universitas"]!.map((x) => Universita.fromJson(x)),
                ),
        pelatihanMahasiswa:
            json["pelatihan_mahasiswa"] == null
                ? []
                : List<dynamic>.from(
                  json["pelatihan_mahasiswa"]!.map((x) => x),
                ),
        praktikRatings:
            json["praktik_ratings"] == null
                ? []
                : List<dynamic>.from(json["praktik_ratings"]!.map((x) => x)),
        rumahSakits:
            json["rumah_sakits"] == null
                ? []
                : List<RumahSakit>.from(
                  json["rumah_sakits"]!.map((x) => RumahSakit.fromJson(x)),
                ),
        province: json["province"],
        city: json["city"],
        district: json["district"],
        village: json["village"],
        levelOfComplexityUjian:
            json["level_of_complexity_ujian"] == null
                ? []
                : List<dynamic>.from(
                  json["level_of_complexity_ujian"]!.map((x) => x),
                ),
        penilaianEtikaMahasiswa:
            json["penilaian_etika_mahasiswa"] == null
                ? []
                : List<dynamic>.from(
                  json["penilaian_etika_mahasiswa"]!.map((x) => x),
                ),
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
    "is_deletable": isDeletable,
    "user": user?.toJson(),
    "universitas":
        universitas == null
            ? []
            : List<dynamic>.from(universitas!.map((x) => x.toJson())),
    "pelatihan_mahasiswa":
        pelatihanMahasiswa == null
            ? []
            : List<dynamic>.from(pelatihanMahasiswa!.map((x) => x)),
    "praktik_ratings":
        praktikRatings == null
            ? []
            : List<dynamic>.from(praktikRatings!.map((x) => x)),
    "rumah_sakits":
        rumahSakits == null
            ? []
            : List<dynamic>.from(rumahSakits!.map((x) => x.toJson())),
    "province": province,
    "city": city,
    "district": district,
    "village": village,
    "level_of_complexity_ujian":
        levelOfComplexityUjian == null
            ? []
            : List<dynamic>.from(levelOfComplexityUjian!.map((x) => x)),
    "penilaian_etika_mahasiswa":
        penilaianEtikaMahasiswa == null
            ? []
            : List<dynamic>.from(penilaianEtikaMahasiswa!.map((x) => x)),
  };
}

class RumahSakit {
  int? id;
  String? nama;
  String? deskripsi;
  String? jenis;
  String? alamat;
  String? postalCode;
  String? villageId;
  String? cityId;
  String? provinceId;
  String? districtId;
  Pivot? pivot;

  RumahSakit({
    this.id,
    this.nama,
    this.deskripsi,
    this.jenis,
    this.alamat,
    this.postalCode,
    this.villageId,
    this.cityId,
    this.provinceId,
    this.districtId,
    this.pivot,
  });

  factory RumahSakit.fromJson(Map<String, dynamic> json) => RumahSakit(
    id: json["id"],
    nama: json["nama"],
    deskripsi: json["deskripsi"],
    jenis: json["jenis"],
    alamat: json["alamat"],
    postalCode: json["postal_code"],
    villageId: json["village_id"],
    cityId: json["city_id"],
    provinceId: json["province_id"],
    districtId: json["district_id"],
    pivot: json["pivot"] == null ? null : Pivot.fromJson(json["pivot"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "nama": nama,
    "deskripsi": deskripsi,
    "jenis": jenis,
    "alamat": alamat,
    "postal_code": postalCode,
    "village_id": villageId,
    "city_id": cityId,
    "province_id": provinceId,
    "district_id": districtId,
    "pivot": pivot?.toJson(),
  };
}

class Pivot {
  String? konsulenId;
  String? rumahSakitId;

  Pivot({this.konsulenId, this.rumahSakitId});

  factory Pivot.fromJson(Map<String, dynamic> json) => Pivot(
    konsulenId: json["konsulen_id"],
    rumahSakitId: json["rumah_sakit_id"],
  );

  Map<String, dynamic> toJson() => {
    "konsulen_id": konsulenId,
    "rumah_sakit_id": rumahSakitId,
  };
}

class Universita {
  int? id;
  String? nama;
  String? slug;
  String? deskripsi;
  String? alamat;
  String? noTelp;
  String? email;
  String? website;
  String? logo;
  String? postalCode;
  String? villageId;
  String? districtId;
  String? cityId;
  String? provinceId;
  String? userId;
  Details? details;

  Universita({
    this.id,
    this.nama,
    this.slug,
    this.deskripsi,
    this.alamat,
    this.noTelp,
    this.email,
    this.website,
    this.logo,
    this.postalCode,
    this.villageId,
    this.districtId,
    this.cityId,
    this.provinceId,
    this.userId,
    this.details,
  });

  factory Universita.fromJson(Map<String, dynamic> json) => Universita(
    id: json["id"],
    nama: json["nama"],
    slug: json["slug"],
    deskripsi: json["deskripsi"],
    alamat: json["alamat"],
    noTelp: json["no_telp"],
    email: json["email"],
    website: json["website"],
    logo: json["logo"],
    postalCode: json["postal_code"],
    villageId: json["village_id"],
    districtId: json["district_id"],
    cityId: json["city_id"],
    provinceId: json["province_id"],
    userId: json["user_id"],
    details: json["details"] == null ? null : Details.fromJson(json["details"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "nama": nama,
    "slug": slug,
    "deskripsi": deskripsi,
    "alamat": alamat,
    "no_telp": noTelp,
    "email": email,
    "website": website,
    "logo": logo,
    "postal_code": postalCode,
    "village_id": villageId,
    "district_id": districtId,
    "city_id": cityId,
    "province_id": provinceId,
    "user_id": userId,
    "details": details?.toJson(),
  };
}

class Details {
  String? konsulenId;
  String? universitasId;

  Details({this.konsulenId, this.universitasId});

  factory Details.fromJson(Map<String, dynamic> json) => Details(
    konsulenId: json["konsulen_id"],
    universitasId: json["universitas_id"],
  );

  Map<String, dynamic> toJson() => {
    "konsulen_id": konsulenId,
    "universitas_id": universitasId,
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
  dynamic langId;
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
