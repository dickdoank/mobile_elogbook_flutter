// To parse this JSON data, do
//
//     final teachingStaffResponseModel = teachingStaffResponseModelFromJson(jsonString);

import 'dart:convert';

TeachingStaffResponseModel teachingStaffResponseModelFromJson(String str) =>
    TeachingStaffResponseModel.fromJson(json.decode(str));

String teachingStaffResponseModelToJson(TeachingStaffResponseModel data) =>
    json.encode(data.toJson());

class TeachingStaffResponseModel {
  int? status;
  String? statusMessage;
  int? dataCount;
  Meta? meta;
  List<DataKonsulenResponseTeaching>? data;

  TeachingStaffResponseModel({
    this.status,
    this.statusMessage,
    this.dataCount,
    this.meta,
    this.data = const [],
  });

  factory TeachingStaffResponseModel.fromJson(Map<String, dynamic> json) =>
      TeachingStaffResponseModel(
        status: json["status"],
        statusMessage: json["statusMessage"],
        dataCount: json["dataCount"],
        meta: json["meta"] == null ? null : Meta.fromJson(json["meta"]),
        data: List<DataKonsulenResponseTeaching>.from(
          json["data"].map((x) => DataKonsulenResponseTeaching.fromJson(x)),
        ),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "dataCount": dataCount,
    "meta": meta?.toJson(),
    "data": List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class DataKonsulenResponseTeaching {
  int? id;
  String? nama;
  String? kode;
  String? kodeBpjs;
  String? lulusan;
  String? spesialisasi;
  String? avatar;
  String? nik;
  String? nip;
  String? userId;
  String? alamat;
  String? postalCode;
  String? villageId;
  String? districtId;
  String? cityId;
  String? provinceId;
  dynamic noTelp;
  User? user;
  List<Universita>? universitas;
  List<PelatihanMahasiswa>? pelatihanMahasiswa;
  List<dynamic>? praktikRatings;
  List<RumahSakit>? rumahSakits;
  City? province;
  City? city;
  City? district;
  City? village;
  List<dynamic>? levelOfComplexityUjian;
  List<PenilaianEtikaMahasiswa>? penilaianEtikaMahasiswa;

  DataKonsulenResponseTeaching({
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
    this.user,
    this.universitas,
    this.pelatihanMahasiswa,
    this.praktikRatings,
    this.rumahSakits,
    this.province,
    this.city,
    this.district,
    this.village,
    this.levelOfComplexityUjian = const [],
    this.penilaianEtikaMahasiswa = const [],
  });

  factory DataKonsulenResponseTeaching.fromJson(
    Map<String, dynamic> json,
  ) => DataKonsulenResponseTeaching(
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
            : List<PelatihanMahasiswa>.from(
              json["pelatihan_mahasiswa"]!.map(
                (x) => PelatihanMahasiswa.fromJson(x),
              ),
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
    province: json["province"] == null ? null : City.fromJson(json["province"]),
    city: json["city"] == null ? null : City.fromJson(json["city"]),
    district: json["district"] == null ? null : City.fromJson(json["district"]),
    village: json["village"] == null ? null : City.fromJson(json["village"]),
    levelOfComplexityUjian:
        json["level_of_complexity_ujian"] == null
            ? []
            : List<dynamic>.from(
              json["level_of_complexity_ujian"]!.map((x) => x),
            ),
    penilaianEtikaMahasiswa:
        json["penilaian_etika_mahasiswa"] == null
            ? []
            : List<PenilaianEtikaMahasiswa>.from(
              json["penilaian_etika_mahasiswa"]!.map(
                (x) => PenilaianEtikaMahasiswa.fromJson(x),
              ),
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
    "user": user?.toJson(),
    "universitas":
        universitas == null
            ? []
            : List<dynamic>.from(universitas!.map((x) => x.toJson())),
    "pelatihan_mahasiswa":
        pelatihanMahasiswa == null
            ? []
            : List<dynamic>.from(pelatihanMahasiswa!.map((x) => x.toJson())),
    "praktik_ratings":
        praktikRatings == null
            ? []
            : List<dynamic>.from(praktikRatings!.map((x) => x)),
    "rumah_sakits":
        rumahSakits == null
            ? []
            : List<dynamic>.from(rumahSakits!.map((x) => x.toJson())),
    "province": province?.toJson(),
    "city": city?.toJson(),
    "district": district?.toJson(),
    "village": village?.toJson(),
    "level_of_complexity_ujian":
        levelOfComplexityUjian == null
            ? []
            : List<dynamic>.from(levelOfComplexityUjian!.map((x) => x)),
    "penilaian_etika_mahasiswa":
        penilaianEtikaMahasiswa == null
            ? []
            : List<dynamic>.from(
              penilaianEtikaMahasiswa!.map((x) => x.toJson()),
            ),
  };
}

class City {
  int? id;
  String? code;
  String? provinceCode;
  String? name;
  String? meta;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? cityCode;
  String? districtCode;

  City({
    this.id,
    this.code,
    this.provinceCode,
    this.name,
    this.meta,
    this.createdAt,
    this.updatedAt,
    this.cityCode,
    this.districtCode,
  });

  factory City.fromJson(Map<String, dynamic> json) => City(
    id: json["id"],
    code: json["code"],
    provinceCode: json["province_code"],
    name: json["name"],
    meta: json["meta"],
    createdAt:
        json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt:
        json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    cityCode: json["city_code"],
    districtCode: json["district_code"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "code": code,
    "province_code": provinceCode,
    "name": name,
    "meta": meta,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "city_code": cityCode,
    "district_code": districtCode,
  };
}

class PelatihanMahasiswa {
  int? id;
  String? mahasiswaId;
  String? pelatihanId;
  String? statusApplikasiId;
  String? rumahSakitId;
  DateTime? tanggalMulai;
  DateTime? tanggalBerakhir;
  String? konsulenId;

  PelatihanMahasiswa({
    this.id,
    this.mahasiswaId,
    this.pelatihanId,
    this.statusApplikasiId,
    this.rumahSakitId,
    this.tanggalMulai,
    this.tanggalBerakhir,
    this.konsulenId,
  });

  factory PelatihanMahasiswa.fromJson(Map<String, dynamic> json) =>
      PelatihanMahasiswa(
        id: json["id"],
        mahasiswaId: json["mahasiswa_id"],
        pelatihanId: json["pelatihan_id"],
        statusApplikasiId: json["status_applikasi_id"],
        rumahSakitId: json["rumah_sakit_id"],
        tanggalMulai:
            json["tanggal_mulai"] == null
                ? null
                : DateTime.parse(json["tanggal_mulai"]),
        tanggalBerakhir:
            json["tanggal_berakhir"] == null
                ? null
                : DateTime.parse(json["tanggal_berakhir"]),
        konsulenId: json["konsulen_id"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "mahasiswa_id": mahasiswaId,
    "pelatihan_id": pelatihanId,
    "status_applikasi_id": statusApplikasiId,
    "rumah_sakit_id": rumahSakitId,
    "tanggal_mulai": tanggalMulai?.toIso8601String(),
    "tanggal_berakhir": tanggalBerakhir?.toIso8601String(),
    "konsulen_id": konsulenId,
  };
}

class PenilaianEtikaMahasiswa {
  int? id;
  String? pelatihanMahasiswaId;
  String? mahasiswaId;
  String? konsulenId;
  DateTime? recordDate;
  String? feedback;
  String? notes;

  PenilaianEtikaMahasiswa({
    this.id,
    this.pelatihanMahasiswaId,
    this.mahasiswaId,
    this.konsulenId,
    this.recordDate,
    this.feedback,
    this.notes,
  });

  factory PenilaianEtikaMahasiswa.fromJson(Map<String, dynamic> json) =>
      PenilaianEtikaMahasiswa(
        id: json["id"],
        pelatihanMahasiswaId: json["pelatihan_mahasiswa_id"],
        mahasiswaId: json["mahasiswa_id"],
        konsulenId: json["konsulen_id"],
        recordDate:
            json["record_date"] == null
                ? null
                : DateTime.parse(json["record_date"]),
        feedback: json["feedback"],
        notes: json["notes"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "pelatihan_mahasiswa_id": pelatihanMahasiswaId,
    "mahasiswa_id": mahasiswaId,
    "konsulen_id": konsulenId,
    "record_date":
        "${recordDate!.year.toString().padLeft(4, '0')}-${recordDate!.month.toString().padLeft(2, '0')}-${recordDate!.day.toString().padLeft(2, '0')}",
    "feedback": feedback,
    "notes": notes,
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
  DateTime? lastLogin;
  dynamic verificationAt;
  String? verificationCode;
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
    lastLogin:
        json["last_login"] == null ? null : DateTime.parse(json["last_login"]),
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
    "last_login": lastLogin?.toIso8601String(),
    "verification_at": verificationAt,
    "verification_code": verificationCode,
    "lang_id": langId,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "logout_time": logoutTime,
  };
}

class Meta {
  int? currentPage;
  int? totalPages;
  int? perPage;
  int? totalCount;
  dynamic nextPageUrl;
  dynamic prevPageUrl;
  String? firstPageUrl;
  String? lastPageUrl;
  List<PageLink>? pageLinks;

  Meta({
    this.currentPage,
    this.totalPages,
    this.perPage,
    this.totalCount,
    this.nextPageUrl,
    this.prevPageUrl,
    this.firstPageUrl,
    this.lastPageUrl,
    this.pageLinks,
  });

  factory Meta.fromJson(Map<String, dynamic> json) => Meta(
    currentPage: json["current_page"],
    totalPages: json["total_pages"],
    perPage: json["per_page"],
    totalCount: json["total_count"],
    nextPageUrl: json["next_page_url"],
    prevPageUrl: json["prev_page_url"],
    firstPageUrl: json["first_page_url"],
    lastPageUrl: json["last_page_url"],
    pageLinks:
        json["page_links"] == null
            ? []
            : List<PageLink>.from(
              json["page_links"]!.map((x) => PageLink.fromJson(x)),
            ),
  );

  Map<String, dynamic> toJson() => {
    "current_page": currentPage,
    "total_pages": totalPages,
    "per_page": perPage,
    "total_count": totalCount,
    "next_page_url": nextPageUrl,
    "prev_page_url": prevPageUrl,
    "first_page_url": firstPageUrl,
    "last_page_url": lastPageUrl,
    "page_links":
        pageLinks == null
            ? []
            : List<dynamic>.from(pageLinks!.map((x) => x.toJson())),
  };
}

class PageLink {
  int? page;
  String? url;

  PageLink({this.page, this.url});

  factory PageLink.fromJson(Map<String, dynamic> json) =>
      PageLink(page: json["page"], url: json["url"]);

  Map<String, dynamic> toJson() => {"page": page, "url": url};
}
