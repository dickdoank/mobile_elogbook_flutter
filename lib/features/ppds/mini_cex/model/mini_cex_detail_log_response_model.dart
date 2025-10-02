// To parse this JSON data, do
//
//     final miniCexLogDetail = miniCexLogDetailFromJson(jsonString);

import 'dart:convert';

MiniCexLogDetailResponseModel miniCexLogDetailFromJson(String str) =>
    MiniCexLogDetailResponseModel.fromJson(json.decode(str));

String miniCexLogDetailToJson(MiniCexLogDetailResponseModel data) =>
    json.encode(data.toJson());

class MiniCexLogDetailResponseModel {
  final int? status;
  final String? statusMessage;
  final MiniCexLogResponseData? data;

  MiniCexLogDetailResponseModel({this.status, this.statusMessage, this.data});

  factory MiniCexLogDetailResponseModel.fromJson(Map<String, dynamic> json) =>
      MiniCexLogDetailResponseModel(
        status: json["status"],
        statusMessage: json["statusMessage"],
        data:
            (json["data"] is Map)
                ? MiniCexLogResponseData.fromJson(json["data"])
                : null,
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "data": data?.toJson(),
  };

  /// ✅ factory data kosong
  factory MiniCexLogDetailResponseModel.empty([String? msg]) =>
      MiniCexLogDetailResponseModel(
        status: 0,
        statusMessage: msg ?? 'No items available',
        data: MiniCexLogResponseData.empty(),
      );
}

class MiniCexLogResponseData {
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
  final dynamic tanggalWaktuDilakukan;
  final dynamic tanggalWaktuSelesai;
  final String? desc;
  final String? slug;
  final List<LevelOfComplexity> levelOfComplexity;
  final List<LevelOfComplexity> satisfying;
  final PelatihanMahasiswa? pelatihanMahasiswa;
  final Mahasiswa? mahasiswa;
  final Konsulen? konsulen;
  final Status? status;
  final Pasien? pasien;
  final Departement? divisi;
  final Departement? departement;
  final Departement? focus;
  final List<dynamic> penilaian;

  MiniCexLogResponseData({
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
    this.pelatihanMahasiswa,
    this.mahasiswa,
    this.konsulen,
    this.status,
    this.pasien,
    this.divisi,
    this.departement,
    this.focus,
    List<dynamic>? penilaian,
  }) : levelOfComplexity = levelOfComplexity ?? const [],
       satisfying = satisfying ?? const [],
       penilaian = penilaian ?? const [];

  factory MiniCexLogResponseData.fromJson(
    Map<String, dynamic> json,
  ) => MiniCexLogResponseData(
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
    tanggalWaktuDiajukan:
        json["tanggal_waktu_diajukan"] != null
            ? DateTime.tryParse(json["tanggal_waktu_diajukan"])
            : null,
    estimateTanggalWaktuDilakukan:
        json["estimate_tanggal_waktu_dilakukan"] != null
            ? DateTime.tryParse(json["estimate_tanggal_waktu_dilakukan"])
            : null,
    tanggalWaktuDisetujui:
        json["tanggal_waktu_disetujui"] != null
            ? DateTime.tryParse(json["tanggal_waktu_disetujui"])
            : null,
    tanggalWaktuDilakukan: json["tanggal_waktu_dilakukan"],
    tanggalWaktuSelesai: json["tanggal_waktu_selesai"],
    desc: json["desc"],
    slug: json["slug"],
    levelOfComplexity:
        (json["level_of_complexity"] is List)
            ? (json["level_of_complexity"] as List)
                .map((x) => LevelOfComplexity.fromJson(x))
                .toList()
            : const [],
    satisfying:
        (json["satisfying"] is List)
            ? (json["satisfying"] as List)
                .map((x) => LevelOfComplexity.fromJson(x))
                .toList()
            : const [],
    pelatihanMahasiswa:
        json["pelatihan_mahasiswa"] != null
            ? PelatihanMahasiswa.fromJson(json["pelatihan_mahasiswa"])
            : null,
    mahasiswa:
        json["mahasiswa"] != null
            ? Mahasiswa.fromJson(json["mahasiswa"])
            : null,
    konsulen:
        json["konsulen"] != null ? Konsulen.fromJson(json["konsulen"]) : null,
    status: json["status"] != null ? Status.fromJson(json["status"]) : null,
    pasien: json["pasien"] != null ? Pasien.fromJson(json["pasien"]) : null,
    divisi:
        json["divisi"] != null ? Departement.fromJson(json["divisi"]) : null,
    departement:
        json["departement"] != null
            ? Departement.fromJson(json["departement"])
            : null,
    focus: json["focus"] != null ? Departement.fromJson(json["focus"]) : null,
    penilaian:
        (json["penilaian"] is List)
            ? (json["penilaian"] as List).toList()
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
    "pelatihan_mahasiswa": pelatihanMahasiswa?.toJson(),
    "mahasiswa": mahasiswa?.toJson(),
    "konsulen": konsulen?.toJson(),
    "status": status?.toJson(),
    "pasien": pasien?.toJson(),
    "divisi": divisi?.toJson(),
    "departement": departement?.toJson(),
    "focus": focus?.toJson(),
    "penilaian": penilaian.map((x) => x).toList(),
  };

  /// ✅ factory data kosong
  factory MiniCexLogResponseData.empty() => MiniCexLogResponseData(
    id: 0,
    namaUjian: '',
    slug: '',
    levelOfComplexity: const [],
    satisfying: const [],
    penilaian: const [],
  );
}

class Departement {
  int? id;
  String? name;
  String? desc;
  String? rumahSakitId;

  Departement({this.id, this.name, this.desc, this.rumahSakitId});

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
  int? id;
  String? nama;
  String? kode;
  String? kodeBpjs;
  String? lulusan;
  String? spesialisasi;
  String? avatar;
  dynamic nik;
  String? nip;
  String? userId;
  String? alamat;
  dynamic postalCode;
  dynamic villageId;
  dynamic districtId;
  dynamic cityId;
  dynamic provinceId;
  dynamic noTelp;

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
  int? id;
  String? ratingId;
  String? ujianId;
  String? raterRole;
  String? raterType;
  String? raterId;
  Rate? rate;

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
        id: json["id"],
        ratingId: json["rating_id"],
        ujianId: json["ujian_id"],
        raterRole: json["rater_role"],
        raterType: json["rater_type"],
        raterId: json["rater_id"],
        rate: json["rate"] == null ? null : Rate.fromJson(json["rate"]),
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "rating_id": ratingId,
    "ujian_id": ujianId,
    "rater_role": raterRole,
    "rater_type": raterType,
    "rater_id": raterId,
    "rate": rate?.toJson(),
  };
}

class Rate {
  int? id;
  String? name;
  dynamic romawiGrader;
  String? desc;
  String? type;
  String? groub;
  String? order;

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
    id: json["id"],
    name: json["name"],
    romawiGrader: json["romawi_grader"],
    desc: json["desc"],
    type: json["type"],
    groub: json["groub"],
    order: json["order"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "romawi_grader": romawiGrader,
    "desc": desc,
    "type": type,
    "groub": groub,
    "order": order,
  };
}

class Mahasiswa {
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
  dynamic jurusan;
  dynamic provinceId;
  dynamic cityId;
  dynamic districtId;
  dynamic villageId;
  dynamic postalCode;
  String? alamat;
  dynamic statusAkademis;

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
  };
}

class Pasien {
  int? id;
  String? rumahSakitId;
  String? typePasienId;
  String? namaPasien;
  String? jenisKelamin;
  String? usia;
  Departement? type;

  Pasien({
    this.id,
    this.rumahSakitId,
    this.typePasienId,
    this.namaPasien,
    this.jenisKelamin,
    this.usia,
    this.type,
  });

  factory Pasien.fromJson(Map<String, dynamic> json) => Pasien(
    id: json["id"],
    rumahSakitId: json["rumah_sakit_id"],
    typePasienId: json["type_pasien_id"],
    namaPasien: json["nama_pasien"],
    jenisKelamin: json["jenis_kelamin"],
    usia: json["usia"],
    type: json["type"] == null ? null : Departement.fromJson(json["type"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "rumah_sakit_id": rumahSakitId,
    "type_pasien_id": typePasienId,
    "nama_pasien": namaPasien,
    "jenis_kelamin": jenisKelamin,
    "usia": usia,
    "type": type?.toJson(),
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

class Status {
  int? id;
  String? type;
  String? category;
  String? name;
  String? desc;

  Status({this.id, this.type, this.category, this.name, this.desc});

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
