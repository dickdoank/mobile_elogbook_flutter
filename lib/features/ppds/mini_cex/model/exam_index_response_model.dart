// To parse this JSON data, do
//
//     final examIndexResponseModel = examIndexResponseModelFromJson(jsonString);

import 'dart:convert';

ExamIndexResponseModel examIndexResponseModelFromJson(String str) =>
    ExamIndexResponseModel.fromJson(json.decode(str));

String examIndexResponseModelToJson(ExamIndexResponseModel data) =>
    json.encode(data.toJson());

class ExamIndexResponseModel {
  int status;
  String statusMessage;
  int dataCount;
  Meta meta;
  List<ExamIndexResponseData> data;

  ExamIndexResponseModel({
    required this.status,
    required this.statusMessage,
    required this.dataCount,
    required this.meta,
    required this.data,
  });

  factory ExamIndexResponseModel.fromJson(Map<String, dynamic> json) =>
      ExamIndexResponseModel(
        status: json["status"],
        statusMessage: json["statusMessage"],
        dataCount: json["dataCount"],
        meta: Meta.fromJson(json["meta"]),
        data: List<ExamIndexResponseData>.from(
          json["data"].map((x) => ExamIndexResponseData.fromJson(x)),
        ),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "dataCount": dataCount,
    "meta": meta.toJson(),
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class ExamIndexResponseData {
  int id;
  String pelatihanMahasiswaId;
  String mahasiswaId;
  String konsulenId;
  String statusId;
  String pasienId;
  String divisiUjianId;
  String departementId;
  String focusUjianId;
  String namaUjian;
  DateTime tanggalWaktuDiajukan;
  DateTime estimateTanggalWaktuDilakukan;
  DateTime tanggalWaktuDisetujui;
  dynamic tanggalWaktuDilakukan;
  dynamic tanggalWaktuSelesai;
  String desc;
  String slug;
  List<LevelOfComplexity> levelOfComplexity;
  List<LevelOfComplexity> satisfying;
  Mahasiswa mahasiswa;
  Konsulen konsulen;
  Status status;
  Pasien pasien;
  Departement divisi;
  Departement departement;
  Departement focus;
  List<Penilaian> penilaian;

  ExamIndexResponseData({
    required this.id,
    required this.pelatihanMahasiswaId,
    required this.mahasiswaId,
    required this.konsulenId,
    required this.statusId,
    required this.pasienId,
    required this.divisiUjianId,
    required this.departementId,
    required this.focusUjianId,
    required this.namaUjian,
    required this.tanggalWaktuDiajukan,
    required this.estimateTanggalWaktuDilakukan,
    required this.tanggalWaktuDisetujui,
    required this.tanggalWaktuDilakukan,
    required this.tanggalWaktuSelesai,
    required this.desc,
    required this.slug,
    required this.levelOfComplexity,
    required this.satisfying,
    required this.mahasiswa,
    required this.konsulen,
    required this.status,
    required this.pasien,
    required this.divisi,
    required this.departement,
    required this.focus,
    required this.penilaian,
  });

  factory ExamIndexResponseData.fromJson(Map<String, dynamic> json) =>
      ExamIndexResponseData(
        id: json["id"],
        pelatihanMahasiswaId: json["pelatihan_mahasiswa_id"],
        mahasiswaId: json["mahasiswa_id"],
        konsulenId: json["konsulen_id"],
        statusId: json["status_id"],
        pasienId: json["pasien_id"],
        divisiUjianId: json["divisi_ujian_id"],
        departementId: json["departement_id"],
        focusUjianId: json["focus_ujian_id"],
        namaUjian: json["nama_ujian"],
        tanggalWaktuDiajukan: DateTime.parse(json["tanggal_waktu_diajukan"]),
        estimateTanggalWaktuDilakukan: DateTime.parse(
          json["estimate_tanggal_waktu_dilakukan"],
        ),
        tanggalWaktuDisetujui: DateTime.parse(json["tanggal_waktu_disetujui"]),
        tanggalWaktuDilakukan: json["tanggal_waktu_dilakukan"],
        tanggalWaktuSelesai: json["tanggal_waktu_selesai"],
        desc: json["desc"],
        slug: json["slug"],
        levelOfComplexity: List<LevelOfComplexity>.from(
          json["level_of_complexity"].map((x) => LevelOfComplexity.fromJson(x)),
        ),
        satisfying: List<LevelOfComplexity>.from(
          json["satisfying"].map((x) => LevelOfComplexity.fromJson(x)),
        ),
        mahasiswa: Mahasiswa.fromJson(json["mahasiswa"]),
        konsulen: Konsulen.fromJson(json["konsulen"]),
        status: Status.fromJson(json["status"]),
        pasien: Pasien.fromJson(json["pasien"]),
        divisi: Departement.fromJson(json["divisi"]),
        departement: Departement.fromJson(json["departement"]),
        focus: Departement.fromJson(json["focus"]),
        penilaian: List<Penilaian>.from(
          json["penilaian"].map((x) => Penilaian.fromJson(x)),
        ),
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
    "tanggal_waktu_diajukan": tanggalWaktuDiajukan.toIso8601String(),
    "estimate_tanggal_waktu_dilakukan":
        estimateTanggalWaktuDilakukan.toIso8601String(),
    "tanggal_waktu_disetujui": tanggalWaktuDisetujui.toIso8601String(),
    "tanggal_waktu_dilakukan": tanggalWaktuDilakukan,
    "tanggal_waktu_selesai": tanggalWaktuSelesai,
    "desc": desc,
    "slug": slug,
    "level_of_complexity": List<dynamic>.from(
      levelOfComplexity.map((x) => x.toJson()),
    ),
    "satisfying": List<dynamic>.from(satisfying.map((x) => x.toJson())),
    "mahasiswa": mahasiswa.toJson(),
    "konsulen": konsulen.toJson(),
    "status": status.toJson(),
    "pasien": pasien.toJson(),
    "divisi": divisi.toJson(),
    "departement": departement.toJson(),
    "focus": focus.toJson(),
    "penilaian": List<dynamic>.from(penilaian.map((x) => x.toJson())),
  };
}

class Departement {
  int id;
  String name;
  String desc;
  String? rumahSakitId;

  Departement({
    required this.id,
    required this.name,
    required this.desc,
    this.rumahSakitId,
  });

  factory Departement.fromJson(Map<String, dynamic> json) => Departement(
    id: json["id"],
    name: json["name"],
    desc: json["desc"],
    rumahSakitId: json["rumah_sakit_id"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "desc": desc,
    "rumah_sakit_id": rumahSakitId,
  };
}

class Konsulen {
  int id;
  String nama;
  String kode;
  String kodeBpjs;
  String lulusan;
  String spesialisasi;
  String avatar;
  String nik;
  String nip;
  String userId;
  String alamat;
  String postalCode;
  String villageId;
  String districtId;
  String cityId;
  String provinceId;
  dynamic noTelp;

  Konsulen({
    required this.id,
    required this.nama,
    required this.kode,
    required this.kodeBpjs,
    required this.lulusan,
    required this.spesialisasi,
    required this.avatar,
    required this.nik,
    required this.nip,
    required this.userId,
    required this.alamat,
    required this.postalCode,
    required this.villageId,
    required this.districtId,
    required this.cityId,
    required this.provinceId,
    required this.noTelp,
  });

  factory Konsulen.fromJson(Map<String, dynamic> json) => Konsulen(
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
  int id;
  String ratingId;
  String ujianId;
  RaterRole raterRole;
  RaterType raterType;
  String raterId;
  Rate rate;

  LevelOfComplexity({
    required this.id,
    required this.ratingId,
    required this.ujianId,
    required this.raterRole,
    required this.raterType,
    required this.raterId,
    required this.rate,
  });

  factory LevelOfComplexity.fromJson(Map<String, dynamic> json) =>
      LevelOfComplexity(
        id: json["id"],
        ratingId: json["rating_id"],
        ujianId: json["ujian_id"],
        raterRole: raterRoleValues.map[json["rater_role"]]!,
        raterType: raterTypeValues.map[json["rater_type"]]!,
        raterId: json["rater_id"],
        rate: Rate.fromJson(json["rate"]),
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "rating_id": ratingId,
    "ujian_id": ujianId,
    "rater_role": raterRoleValues.reverse[raterRole],
    "rater_type": raterTypeValues.reverse[raterType],
    "rater_id": raterId,
    "rate": rate.toJson(),
  };
}

class Rate {
  int id;
  String name;
  dynamic romawiGrader;
  String desc;
  Type type;
  Groub groub;
  String order;

  Rate({
    required this.id,
    required this.name,
    required this.romawiGrader,
    required this.desc,
    required this.type,
    required this.groub,
    required this.order,
  });

  factory Rate.fromJson(Map<String, dynamic> json) => Rate(
    id: json["id"],
    name: json["name"],
    romawiGrader: json["romawi_grader"],
    desc: json["desc"],
    type: typeValues.map[json["type"]]!,
    groub: groubValues.map[json["groub"]]!,
    order: json["order"],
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
  int id;
  String userId;
  String universitasId;
  String nama;
  String nik;
  String nim;
  String tempatLahir;
  String jenisKelamin;
  DateTime tanggalLahir;
  String noTelp;
  String tahunAngkatan;
  String avatar;
  String? jurusan;
  dynamic provinceId;
  dynamic cityId;
  dynamic districtId;
  dynamic villageId;
  dynamic postalCode;
  String? alamat;
  dynamic statusAkademis;

  Mahasiswa({
    required this.id,
    required this.userId,
    required this.universitasId,
    required this.nama,
    required this.nik,
    required this.nim,
    required this.tempatLahir,
    required this.jenisKelamin,
    required this.tanggalLahir,
    required this.noTelp,
    required this.tahunAngkatan,
    required this.avatar,
    required this.jurusan,
    required this.provinceId,
    required this.cityId,
    required this.districtId,
    required this.villageId,
    required this.postalCode,
    required this.alamat,
    required this.statusAkademis,
  });

  factory Mahasiswa.fromJson(Map<String, dynamic> json) => Mahasiswa(
    id: json["id"],
    userId: json["user_id"],
    universitasId: json["universitas_id"],
    nama: json["nama"],
    nik: json["nik"],
    nim: json["nim"],
    tempatLahir: json["tempat_lahir"],
    jenisKelamin: json["jenis_kelamin"],
    tanggalLahir: DateTime.parse(json["tanggal_lahir"]),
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
        "${tanggalLahir.year.toString().padLeft(4, '0')}-${tanggalLahir.month.toString().padLeft(2, '0')}-${tanggalLahir.day.toString().padLeft(2, '0')}",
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
  int id;
  String rumahSakitId;
  String typePasienId;
  String namaPasien;
  String jenisKelamin;
  String usia;

  Pasien({
    required this.id,
    required this.rumahSakitId,
    required this.typePasienId,
    required this.namaPasien,
    required this.jenisKelamin,
    required this.usia,
  });

  factory Pasien.fromJson(Map<String, dynamic> json) => Pasien(
    id: json["id"],
    rumahSakitId: json["rumah_sakit_id"],
    typePasienId: json["type_pasien_id"],
    namaPasien: json["nama_pasien"],
    jenisKelamin: json["jenis_kelamin"],
    usia: json["usia"],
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
  int id;
  String ujianId;
  String mahasiswaId;
  String konsulenId;
  String penilaianId;
  String nilaiId;
  String observationDuration;
  String feedbackDuration;

  Penilaian({
    required this.id,
    required this.ujianId,
    required this.mahasiswaId,
    required this.konsulenId,
    required this.penilaianId,
    required this.nilaiId,
    required this.observationDuration,
    required this.feedbackDuration,
  });

  factory Penilaian.fromJson(Map<String, dynamic> json) => Penilaian(
    id: json["id"],
    ujianId: json["ujian_id"],
    mahasiswaId: json["mahasiswa_id"],
    konsulenId: json["konsulen_id"],
    penilaianId: json["penilaian_id"],
    nilaiId: json["nilai_id"],
    observationDuration: json["observation_duration"],
    feedbackDuration: json["feedback_duration"],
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
  int id;
  String type;
  String category;
  String name;
  String desc;

  Status({
    required this.id,
    required this.type,
    required this.category,
    required this.name,
    required this.desc,
  });

  factory Status.fromJson(Map<String, dynamic> json) => Status(
    id: json["id"],
    type: json["type"],
    category: json["category"],
    name: json["name"],
    desc: json["desc"],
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
  int currentPage;
  int totalPages;
  int perPage;
  int totalCount;
  dynamic nextPageUrl;
  dynamic prevPageUrl;
  String firstPageUrl;
  String lastPageUrl;
  List<PageLink> pageLinks;

  Meta({
    required this.currentPage,
    required this.totalPages,
    required this.perPage,
    required this.totalCount,
    required this.nextPageUrl,
    required this.prevPageUrl,
    required this.firstPageUrl,
    required this.lastPageUrl,
    required this.pageLinks,
  });
  factory Meta.empty() => Meta(
    currentPage: 0,
    totalPages: 0,
    perPage: 0,
    totalCount: 0,
    nextPageUrl: null,
    prevPageUrl: null,
    firstPageUrl: '',
    lastPageUrl: '',
    pageLinks: <PageLink>[],
  );
  factory Meta.fromJson(Map<String, dynamic> json) => Meta(
    currentPage: json["current_page"],
    totalPages: json["total_pages"],
    perPage: json["per_page"],
    totalCount: json["total_count"],
    nextPageUrl: json["next_page_url"],
    prevPageUrl: json["prev_page_url"],
    firstPageUrl: json["first_page_url"],
    lastPageUrl: json["last_page_url"],
    pageLinks: List<PageLink>.from(
      json["page_links"].map((x) => PageLink.fromJson(x)),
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
    "page_links": List<dynamic>.from(pageLinks.map((x) => x.toJson())),
  };
}

class PageLink {
  int page;
  String url;

  PageLink({required this.page, required this.url});

  factory PageLink.fromJson(Map<String, dynamic> json) =>
      PageLink(page: json["page"], url: json["url"]);

  Map<String, dynamic> toJson() => {"page": page, "url": url};
}

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
