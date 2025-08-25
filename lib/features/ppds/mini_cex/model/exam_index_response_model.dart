// exam_index_response_model_safe.dart
import 'dart:convert';

ExamIndexResponseModel examIndexResponseModelFromJson(String str) =>
    ExamIndexResponseModel.fromJson(json.decode(str) as Map<String, dynamic>);

String examIndexResponseModelToJson(ExamIndexResponseModel data) =>
    json.encode(data.toJson());

// ---------- Helpers ----------
int? toInt(dynamic v) {
  if (v == null) return null;
  if (v is int) return v;
  return int.tryParse(v.toString());
}

String? toStr(dynamic v) => v?.toString();
DateTime? toDate(dynamic v) {
  if (v == null) return null;
  final s = v.toString();
  try {
    return DateTime.parse(s);
  } catch (_) {
    return null;
  }
}
// -----------------------------

class ExamIndexResponseModel {
  final int? status;
  final String? statusMessage;
  final int? dataCount;
  final Meta meta;
  final List<ExamIndexResponseData> data;

  ExamIndexResponseModel({
    this.status,
    this.statusMessage,
    this.dataCount,
    Meta? meta,
    List<ExamIndexResponseData>? data,
  }) : meta = meta ?? Meta.empty(),
       data = data ?? const [];

  factory ExamIndexResponseModel.fromJson(Map<String, dynamic> json) {
    final rawData = json['data'];
    return ExamIndexResponseModel(
      status: toInt(json['status']),
      statusMessage: toStr(json['statusMessage']),
      dataCount: toInt(json['dataCount']),
      meta: (json['meta'] is Map) ? Meta.fromJson(json['meta']) : Meta.empty(),
      data:
          (rawData is List)
              ? rawData
                  .whereType<Map<String, dynamic>>()
                  .map(ExamIndexResponseData.fromJson)
                  .toList()
              : const [],
    );
  }

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "dataCount": dataCount,
    "meta": meta.toJson(),
    "data": data.map((x) => x.toJson()).toList(),
  };
}

class ExamIndexResponseData {
  final int? id;
  final String? pelatihanMahasiswaId;
  final String? mahasiswaId;
  final String? konsulenId;
  final String? statusId;
  final String? pasienId;
  final String? divisiUjianId;
  final String? departementId;
  final String? focusUjianId;
  final String? namaUjian;
  final DateTime? tanggalWaktuDiajukan;
  final DateTime? estimateTanggalWaktuDilakukan;
  final DateTime? tanggalWaktuDisetujui;
  final String?
  tanggalWaktuDilakukan; // biarkan dynamic kalau dari BE bisa null/string
  final String? tanggalWaktuSelesai; // idem
  final String? desc;
  final String? slug;
  final List<LevelOfComplexity> levelOfComplexity;
  final List<LevelOfComplexity> satisfying;
  final Mahasiswa? mahasiswa;
  final Konsulen? konsulen;
  final Status? status;
  final Pasien? pasien;
  final Departement? divisi;
  final Departement? departement;
  final Departement? focus;
  final List<Penilaian> penilaian;

  ExamIndexResponseData({
    this.id,
    this.pelatihanMahasiswaId,
    this.mahasiswaId,
    this.konsulenId,
    this.statusId,
    this.pasienId,
    this.divisiUjianId,
    this.departementId,
    this.focusUjianId,
    this.namaUjian,
    this.tanggalWaktuDiajukan,
    this.estimateTanggalWaktuDilakukan,
    this.tanggalWaktuDisetujui,
    this.tanggalWaktuDilakukan,
    this.tanggalWaktuSelesai,
    this.desc,
    this.slug,
    List<LevelOfComplexity>? levelOfComplexity,
    List<LevelOfComplexity>? satisfying,
    this.mahasiswa,
    this.konsulen,
    this.status,
    this.pasien,
    this.divisi,
    this.departement,
    this.focus,
    List<Penilaian>? penilaian,
  }) : levelOfComplexity = levelOfComplexity ?? const [],
       satisfying = satisfying ?? const [],
       penilaian = penilaian ?? const [];

  factory ExamIndexResponseData.fromJson(
    Map<String, dynamic> json,
  ) => ExamIndexResponseData(
    id: toInt(json["id"]),
    pelatihanMahasiswaId: toStr(json["pelatihan_mahasiswa_id"]),
    mahasiswaId: toStr(json["mahasiswa_id"]),
    konsulenId: toStr(json["konsulen_id"]),
    statusId: toStr(json["status_id"]),
    pasienId: toStr(json["pasien_id"]),
    divisiUjianId: toStr(json["divisi_ujian_id"]),
    departementId: toStr(json["departement_id"]),
    focusUjianId: toStr(json["focus_ujian_id"]),
    namaUjian: toStr(json["nama_ujian"]),
    tanggalWaktuDiajukan: toDate(json["tanggal_waktu_diajukan"]),
    estimateTanggalWaktuDilakukan: toDate(
      json["estimate_tanggal_waktu_dilakukan"],
    ),
    tanggalWaktuDisetujui: toDate(json["tanggal_waktu_disetujui"]),
    tanggalWaktuDilakukan: json["tanggal_waktu_dilakukan"],
    tanggalWaktuSelesai: json["tanggal_waktu_selesai"],
    desc: toStr(json["desc"]),
    slug: toStr(json["slug"]),
    levelOfComplexity:
        (json["level_of_complexity"] is List)
            ? (json["level_of_complexity"] as List)
                .whereType<Map<String, dynamic>>()
                .map(LevelOfComplexity.fromJson)
                .toList()
            : const [],
    satisfying:
        (json["satisfying"] is List)
            ? (json["satisfying"] as List)
                .whereType<Map<String, dynamic>>()
                .map(LevelOfComplexity.fromJson)
                .toList()
            : const [],
    mahasiswa:
        (json["mahasiswa"] is Map)
            ? Mahasiswa.fromJson(json["mahasiswa"])
            : null,
    konsulen:
        (json["konsulen"] is Map) ? Konsulen.fromJson(json["konsulen"]) : null,
    status: (json["status"] is Map) ? Status.fromJson(json["status"]) : null,
    pasien: (json["pasien"] is Map) ? Pasien.fromJson(json["pasien"]) : null,
    divisi:
        (json["divisi"] is Map) ? Departement.fromJson(json["divisi"]) : null,
    departement:
        (json["departement"] is Map)
            ? Departement.fromJson(json["departement"])
            : null,
    focus: (json["focus"] is Map) ? Departement.fromJson(json["focus"]) : null,
    penilaian:
        (json["penilaian"] is List)
            ? (json["penilaian"] as List)
                .whereType<Map<String, dynamic>>()
                .map(Penilaian.fromJson)
                .toList()
            : const [],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "pelatihan_mahasiswa_id": pelatihanMahasiswaId,
    "mahasiswa_id": mahasiswaId,
    "konsulen_id": konsulenId,
    "status_id": statusId,
    "pasien_id": pasienId,
    "divisi_ujian_id": divisiUjianId,
    "departement_id": departementId,
    "focus_ujian_id": focusUjianId,
    "nama_ujian": namaUjian,
    "tanggal_waktu_diajukan": tanggalWaktuDiajukan?.toIso8601String(),
    "estimate_tanggal_waktu_dilakukan":
        estimateTanggalWaktuDilakukan?.toIso8601String(),
    "tanggal_waktu_disetujui": tanggalWaktuDisetujui?.toIso8601String(),
    "tanggal_waktu_dilakukan": tanggalWaktuDilakukan,
    "tanggal_waktu_selesai": tanggalWaktuSelesai,
    "desc": desc,
    "slug": slug,
    "level_of_complexity": levelOfComplexity.map((x) => x.toJson()).toList(),
    "satisfying": satisfying.map((x) => x.toJson()).toList(),
    "mahasiswa": mahasiswa?.toJson(),
    "konsulen": konsulen?.toJson(),
    "status": status?.toJson(),
    "pasien": pasien?.toJson(),
    "divisi": divisi?.toJson(),
    "departement": departement?.toJson(),
    "focus": focus?.toJson(),
    "penilaian": penilaian.map((x) => x.toJson()).toList(),
  };
}

class Departement {
  final int? id;
  final String? name;
  final String? desc;
  final String? rumahSakitId;

  Departement({this.id, this.name, this.desc, this.rumahSakitId});

  factory Departement.fromJson(Map<String, dynamic> json) => Departement(
    id: toInt(json["id"]),
    name: toStr(json["name"]),
    desc: toStr(json["desc"]),
    rumahSakitId: toStr(json["rumah_sakit_id"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "desc": desc,
    "rumah_sakit_id": rumahSakitId,
  };
}

class Konsulen {
  final int? id;
  final String? nama;
  final String? kode;
  final String? kodeBpjs;
  final String? lulusan;
  final String? spesialisasi;
  final String? avatar;
  final String? nik;
  final String? nip;
  final String? userId;
  final String? alamat;
  final String? postalCode;
  final String? villageId;
  final String? districtId;
  final String? cityId;
  final String? provinceId;
  final dynamic noTelp;

  Konsulen({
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
  });

  factory Konsulen.fromJson(Map<String, dynamic> json) => Konsulen(
    id: toInt(json["id"]),
    nama: toStr(json["nama"]),
    kode: toStr(json["kode"]),
    kodeBpjs: toStr(json["kode_bpjs"]),
    lulusan: toStr(json["lulusan"]),
    spesialisasi: toStr(json["spesialisasi"]),
    avatar: toStr(json["avatar"]),
    nik: toStr(json["nik"]),
    nip: toStr(json["nip"]),
    userId: toStr(json["user_id"]),
    alamat: toStr(json["alamat"]),
    postalCode: toStr(json["postal_code"]),
    villageId: toStr(json["village_id"]),
    districtId: toStr(json["district_id"]),
    cityId: toStr(json["city_id"]),
    provinceId: toStr(json["province_id"]),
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

class LevelOfComplexity {
  final int? id;
  final String? ratingId;
  final String? ujianId;
  final RaterRole? raterRole;
  final RaterType? raterType;
  final String? raterId;
  final Rate? rate;

  LevelOfComplexity({
    this.id,
    this.ratingId,
    this.ujianId,
    this.raterRole,
    this.raterType,
    this.raterId,
    this.rate,
  });

  factory LevelOfComplexity.fromJson(Map<String, dynamic> json) =>
      LevelOfComplexity(
        id: toInt(json["id"]),
        ratingId: toStr(json["rating_id"]),
        ujianId: toStr(json["ujian_id"]),
        raterRole: raterRoleValues.map[toStr(json["rater_role"]) ?? ""],
        raterType: raterTypeValues.map[toStr(json["rater_type"]) ?? ""],
        raterId: toStr(json["rater_id"]),
        rate: (json["rate"] is Map) ? Rate.fromJson(json["rate"]) : null,
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "rating_id": ratingId,
    "ujian_id": ujianId,
    "rater_role": raterRoleValues.reverse[raterRole],
    "rater_type": raterTypeValues.reverse[raterType],
    "rater_id": raterId,
    "rate": rate?.toJson(),
  };
}

class Rate {
  final int? id;
  final String? name;
  final dynamic romawiGrader;
  final String? desc;
  final Type? type;
  final Groub? groub;
  final String? order;

  Rate({
    this.id,
    this.name,
    this.romawiGrader,
    this.desc,
    this.type,
    this.groub,
    this.order,
  });

  factory Rate.fromJson(Map<String, dynamic> json) => Rate(
    id: toInt(json["id"]),
    name: toStr(json["name"]),
    romawiGrader: json["romawi_grader"],
    desc: toStr(json["desc"]),
    type: typeValues.map[toStr(json["type"]) ?? ""],
    groub: groubValues.map[toStr(json["groub"]) ?? ""],
    order: toStr(json["order"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "romawi_grader": romawiGrader,
    "desc": desc,
    "type": typeValues.reverse[type],
    "groub": groubValues.reverse[groub],
    "order": order,
  };
}

enum Groub { CLINICAL_SKILL, MINICEK }

final groubValues = EnumValues({
  "clinical-skill": Groub.CLINICAL_SKILL,
  "minicek": Groub.MINICEK,
});

enum Type { DIFFICULTY, SATISFACTION_WITH_MINI_CEX }

final typeValues = EnumValues({
  "difficulty": Type.DIFFICULTY,
  "Satisfaction with MiniCEX": Type.SATISFACTION_WITH_MINI_CEX,
});

enum RaterRole { KONSULEN, PPDS }

final raterRoleValues = EnumValues({
  "Konsulen": RaterRole.KONSULEN,
  "PPDS": RaterRole.PPDS,
});

enum RaterType { APP_MODELS_AUTH_USER }

final raterTypeValues = EnumValues({
  "App\\Models\\Auth\\User": RaterType.APP_MODELS_AUTH_USER,
});

class Mahasiswa {
  final int? id;
  final String? userId;
  final String? universitasId;
  final String? nama;
  final String? nik;
  final String? nim;
  final String? tempatLahir;
  final String? jenisKelamin;
  final DateTime? tanggalLahir;
  final String? noTelp;
  final String? tahunAngkatan;
  final String? avatar;
  final String? jurusan;
  final dynamic provinceId;
  final dynamic cityId;
  final dynamic districtId;
  final dynamic villageId;
  final dynamic postalCode;
  final String? alamat;
  final dynamic statusAkademis;

  Mahasiswa({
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
  });

  factory Mahasiswa.fromJson(Map<String, dynamic> json) => Mahasiswa(
    id: toInt(json["id"]),
    userId: toStr(json["user_id"]),
    universitasId: toStr(json["universitas_id"]),
    nama: toStr(json["nama"]),
    nik: toStr(json["nik"]),
    nim: toStr(json["nim"]),
    tempatLahir: toStr(json["tempat_lahir"]),
    jenisKelamin: toStr(json["jenis_kelamin"]),
    tanggalLahir: toDate(json["tanggal_lahir"]),
    noTelp: toStr(json["no_telp"]),
    tahunAngkatan: toStr(json["tahun_angkatan"]),
    avatar: toStr(json["avatar"]),
    jurusan: toStr(json["jurusan"]),
    provinceId: json["province_id"],
    cityId: json["city_id"],
    districtId: json["district_id"],
    villageId: json["village_id"],
    postalCode: json["postal_code"],
    alamat: toStr(json["alamat"]),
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
        tanggalLahir == null
            ? null
            : "${tanggalLahir!.year.toString().padLeft(4, '0')}-${tanggalLahir!.month.toString().padLeft(2, '0')}-${tanggalLahir!.day.toString().padLeft(2, '0')}",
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
  };
}

class Pasien {
  final int? id;
  final String? rumahSakitId;
  final String? typePasienId;
  final String? namaPasien;
  final String? jenisKelamin;
  final String? usia;

  Pasien({
    this.id,
    this.rumahSakitId,
    this.typePasienId,
    this.namaPasien,
    this.jenisKelamin,
    this.usia,
  });

  factory Pasien.fromJson(Map<String, dynamic> json) => Pasien(
    id: toInt(json["id"]),
    rumahSakitId: toStr(json["rumah_sakit_id"]),
    typePasienId: toStr(json["type_pasien_id"]),
    namaPasien: toStr(json["nama_pasien"]),
    jenisKelamin: toStr(json["jenis_kelamin"]),
    usia: toStr(json["usia"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "rumah_sakit_id": rumahSakitId,
    "type_pasien_id": typePasienId,
    "nama_pasien": namaPasien,
    "jenis_kelamin": jenisKelamin,
    "usia": usia,
  };
}

class Penilaian {
  final int? id;
  final String? ujianId;
  final String? mahasiswaId;
  final String? konsulenId;
  final String? penilaianId;
  final String? nilaiId;
  final String? observationDuration;
  final String? feedbackDuration;

  Penilaian({
    this.id,
    this.ujianId,
    this.mahasiswaId,
    this.konsulenId,
    this.penilaianId,
    this.nilaiId,
    this.observationDuration,
    this.feedbackDuration,
  });

  factory Penilaian.fromJson(Map<String, dynamic> json) => Penilaian(
    id: toInt(json["id"]),
    ujianId: toStr(json["ujian_id"]),
    mahasiswaId: toStr(json["mahasiswa_id"]),
    konsulenId: toStr(json["konsulen_id"]),
    penilaianId: toStr(json["penilaian_id"]),
    nilaiId: toStr(json["nilai_id"]),
    observationDuration: toStr(json["observation_duration"]),
    feedbackDuration: toStr(json["feedback_duration"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "ujian_id": ujianId,
    "mahasiswa_id": mahasiswaId,
    "konsulen_id": konsulenId,
    "penilaian_id": penilaianId,
    "nilai_id": nilaiId,
    "observation_duration": observationDuration,
    "feedback_duration": feedbackDuration,
  };
}

class Status {
  final int? id;
  final String? type;
  final String? category;
  final String? name;
  final String? desc;

  Status({this.id, this.type, this.category, this.name, this.desc});

  factory Status.fromJson(Map<String, dynamic> json) => Status(
    id: toInt(json["id"]),
    type: toStr(json["type"]),
    category: toStr(json["category"]),
    name: toStr(json["name"]),
    desc: toStr(json["desc"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type": type,
    "category": category,
    "name": name,
    "desc": desc,
  };
}

class Meta {
  final int? currentPage;
  final int? totalPages;
  final int? perPage;
  final int? totalCount;
  final dynamic nextPageUrl;
  final dynamic prevPageUrl;
  final String? firstPageUrl;
  final String? lastPageUrl;
  final List<PageLink> pageLinks;

  Meta({
    this.currentPage,
    this.totalPages,
    this.perPage,
    this.totalCount,
    this.nextPageUrl,
    this.prevPageUrl,
    this.firstPageUrl,
    this.lastPageUrl,
    List<PageLink>? pageLinks,
  }) : pageLinks = pageLinks ?? const [];

  factory Meta.empty() => Meta(
    currentPage: 0,
    totalPages: 0,
    perPage: 0,
    totalCount: 0,
    nextPageUrl: null,
    prevPageUrl: null,
    firstPageUrl: '',
    lastPageUrl: '',
    pageLinks: const [],
  );

  factory Meta.fromJson(Map<String, dynamic> json) => Meta(
    currentPage: toInt(json["current_page"]),
    totalPages: toInt(json["total_pages"]),
    perPage: toInt(json["per_page"]),
    totalCount: toInt(json["total_count"]),
    nextPageUrl: json["next_page_url"],
    prevPageUrl: json["prev_page_url"],
    firstPageUrl: toStr(json["first_page_url"]),
    lastPageUrl: toStr(json["last_page_url"]),
    pageLinks:
        (json["page_links"] is List)
            ? (json["page_links"] as List)
                .whereType<Map<String, dynamic>>()
                .map(PageLink.fromJson)
                .toList()
            : const [],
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
    "page_links": pageLinks.map((x) => x.toJson()).toList(),
  };
}

class PageLink {
  final int? page;
  final String? url;

  PageLink({this.page, this.url});

  factory PageLink.fromJson(Map<String, dynamic> json) =>
      PageLink(page: toInt(json["page"]), url: toStr(json["url"]));

  Map<String, dynamic> toJson() => {"page": page, "url": url};
}

class EnumValues<T> {
  final Map<String, T> map;
  late final Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
