class EthicalViolationResponseModel {
  int? status;
  String? statusMessage;
  int? dataCount;
  Meta? meta;
  List<EthicalViolationStudent> data; // non-nullable

  EthicalViolationResponseModel({
    this.status,
    this.statusMessage,
    this.dataCount,
    this.meta,
    required this.data,
  });

  factory EthicalViolationResponseModel.fromJson(Map<String, dynamic> json) =>
      EthicalViolationResponseModel(
        status: json["status"],
        statusMessage: json["statusMessage"],
        dataCount: json["dataCount"],
        meta: json["meta"] == null ? null : Meta.fromJson(json["meta"]),
        data:
            (json["data"] as List<dynamic>?)
                ?.map((x) => EthicalViolationStudent.fromJson(x))
                .toList() ??
            [],
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "dataCount": dataCount,
    "meta": meta?.toJson(),
    "data": data.map((x) => x.toJson()).toList(),
  };
}

class EthicalViolationStudent {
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
  String? provinceId;
  String? cityId;
  String? districtId;
  String? villageId;
  String? postalCode;
  String? alamat;
  dynamic statusAkademis;
  dynamic konsulen;
  City? province;
  City? city;
  City? district;
  City? village;
  List<dynamic>? penilaianEtika;

  EthicalViolationStudent({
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
    this.konsulen,
    this.province,
    this.city,
    this.district,
    this.village,
    this.penilaianEtika,
  });

  factory EthicalViolationStudent.fromJson(
    Map<String, dynamic> json,
  ) => EthicalViolationStudent(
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
    konsulen: json["konsulen"],
    province: json["province"] == null ? null : City.fromJson(json["province"]),
    city: json["city"] == null ? null : City.fromJson(json["city"]),
    district: json["district"] == null ? null : City.fromJson(json["district"]),
    village: json["village"] == null ? null : City.fromJson(json["village"]),
    penilaianEtika:
        json["penilaian_etika"] == null
            ? []
            : List<dynamic>.from(json["penilaian_etika"]),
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
    "tanggal_lahir": tanggalLahir?.toIso8601String(),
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
    "konsulen": konsulen,
    "province": province?.toJson(),
    "city": city?.toJson(),
    "district": district?.toJson(),
    "village": village?.toJson(),
    "penilaian_etika": penilaianEtika ?? [],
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

class Meta {
  int? currentPage;
  int? totalPages;
  int? perPage;
  int? totalCount;
  String? nextPageUrl;
  dynamic prevPageUrl;
  String? firstPageUrl;
  String? lastPageUrl;

  Meta({
    this.currentPage,
    this.totalPages,
    this.perPage,
    this.totalCount,
    this.nextPageUrl,
    this.prevPageUrl,
    this.firstPageUrl,
    this.lastPageUrl,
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
  };
}
