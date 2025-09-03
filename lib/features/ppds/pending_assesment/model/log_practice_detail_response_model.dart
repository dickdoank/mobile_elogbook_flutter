// To parse this JSON data, do
//
//     final logPraktikDetailResponseModel = logPraktikDetailResponseModelFromJson(jsonString);

import 'dart:convert';

LogPracticeDetailResponseModel logPraktikDetailResponseModelFromJson(
  String str,
) => LogPracticeDetailResponseModel.fromJson(json.decode(str));

String logPraktikDetailResponseModelToJson(
  LogPracticeDetailResponseModel data,
) => json.encode(data.toJson());

class LogPracticeDetailResponseModel {
  int? status;
  String? statusMessage;
  LogPracticeDetailDataResponse? data;

  LogPracticeDetailResponseModel({this.status, this.statusMessage, this.data});

  factory LogPracticeDetailResponseModel.fromJson(Map<String, dynamic> json) =>
      LogPracticeDetailResponseModel(
        status: json["status"] ?? 0,
        statusMessage: json["statusMessage"] ?? '',
        data:
            json["data"] == null
                ? LogPracticeDetailDataResponse.empty()
                : LogPracticeDetailDataResponse.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "data": data?.toJson(),
  };

  /// ✅ versi kosong
  factory LogPracticeDetailResponseModel.empty([String? msg]) =>
      LogPracticeDetailResponseModel(
        status: 0,
        statusMessage: msg ?? "Empty",
        data: LogPracticeDetailDataResponse.empty(),
      );
}

class LogPracticeDetailDataResponse {
  int? id;
  String? mahasiswaPraktikId;
  String? statusId;
  String? tindakanId;
  String? konsulenId;
  String? namaKegiatan;
  String? deskripsi;
  DateTime? tanggalWaktuLog;
  String? nilai;
  String? deskripsiNilai;
  String? medicalRecordNumber;
  String? patientName;
  String? selfReflection;
  PracticeStudent? mahasiswaPraktik;
  Status? status;
  Tindakan? tindakan;
  Konsulen? konsulen;
  List<Rating>? rating;

  LogPracticeDetailDataResponse({
    this.id,
    this.mahasiswaPraktikId,
    this.statusId,
    this.tindakanId,
    this.konsulenId,
    this.namaKegiatan,
    this.deskripsi,
    this.tanggalWaktuLog,
    this.nilai,
    this.deskripsiNilai,
    this.medicalRecordNumber,
    this.patientName,
    this.selfReflection,
    this.mahasiswaPraktik,
    this.status,
    this.tindakan,
    this.konsulen,
    this.rating,
  });

  factory LogPracticeDetailDataResponse.fromJson(Map<String, dynamic> json) =>
      LogPracticeDetailDataResponse(
        id: json["id"] ?? 0,
        mahasiswaPraktikId: json["mahasiswa_praktik_id"]?.toString(),
        statusId: json["status_id"]?.toString(),
        tindakanId: json["tindakan_id"]?.toString(),
        konsulenId: json["konsulen_id"]?.toString(),
        namaKegiatan: json["nama_kegiatan"] ?? '',
        deskripsi: json["deskripsi"] ?? '',
        tanggalWaktuLog:
            json["tanggal_waktu_log"] == null
                ? null
                : DateTime.tryParse(json["tanggal_waktu_log"] ?? ''),
        nilai: json["nilai"],
        deskripsiNilai: json["deskripsi_nilai"],
        medicalRecordNumber: json["medical_record_number"] ?? '',
        patientName: json["patient_name"] ?? '',
        selfReflection: json["self_reflection"] ?? '',
        mahasiswaPraktik:
            json["mahasiswa_praktik"] == null
                ? PracticeStudent.empty()
                : PracticeStudent.fromJson(json["mahasiswa_praktik"]),
        status:
            json["status"] == null
                ? Status.empty()
                : Status.fromJson(json["status"]),
        tindakan:
            json["tindakan"] == null
                ? Tindakan.empty()
                : Tindakan.fromJson(json["tindakan"]),
        konsulen:
            json["konsulen"] == null
                ? Konsulen.empty()
                : Konsulen.fromJson(json["konsulen"]),
        rating:
            (json["rating"] as List? ?? [])
                .map((x) => Rating.fromJson(x))
                .toList(),
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "mahasiswa_praktik_id": mahasiswaPraktikId,
    "status_id": statusId,
    "tindakan_id": tindakanId,
    "konsulen_id": konsulenId,
    "nama_kegiatan": namaKegiatan,
    "deskripsi": deskripsi,
    "tanggal_waktu_log": tanggalWaktuLog?.toIso8601String(),
    "nilai": nilai,
    "deskripsi_nilai": deskripsiNilai,
    "medical_record_number": medicalRecordNumber,
    "patient_name": patientName,
    "self_reflection": selfReflection,
    "mahasiswa_praktik": mahasiswaPraktik?.toJson(),
    "status": status?.toJson(),
    "tindakan": tindakan?.toJson(),
    "konsulen": konsulen?.toJson(),
    "rating": rating?.map((x) => x.toJson()).toList() ?? [],
  };

  /// ✅ versi kosong
  factory LogPracticeDetailDataResponse.empty() =>
      LogPracticeDetailDataResponse(
        id: 0,
        mahasiswaPraktikId: '',
        statusId: '',
        tindakanId: '',
        konsulenId: '',
        namaKegiatan: '',
        deskripsi: '',
        tanggalWaktuLog: null,
        nilai: null,
        deskripsiNilai: null,
        medicalRecordNumber: '',
        patientName: '',
        selfReflection: '',
        mahasiswaPraktik: PracticeStudent.empty(),
        status: Status.empty(),
        tindakan: Tindakan.empty(),
        konsulen: Konsulen.empty(),
        rating: const [],
      );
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
    id: json["id"] ?? 0,
    nama: json["nama"] ?? '',
    kode: json["kode"] ?? '',
    kodeBpjs: json["kode_bpjs"] ?? '',
    lulusan: json["lulusan"] ?? '',
    spesialisasi: json["spesialisasi"] ?? '',
    avatar: json["avatar"] ?? '',
    nik: json["nik"],
    nip: json["nip"]?.toString(),
    userId: json["user_id"]?.toString(),
    alamat: json["alamat"] ?? '',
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

  /// ✅ versi kosong
  factory Konsulen.empty() => Konsulen(
    id: 0,
    nama: '',
    kode: '',
    kodeBpjs: '',
    lulusan: '',
    spesialisasi: '',
    avatar: '',
    nik: null,
    nip: '',
    userId: '',
    alamat: '',
    postalCode: null,
    villageId: null,
    districtId: null,
    cityId: null,
    provinceId: null,
    noTelp: null,
  );
}

class PracticeStudent {
  int? id;
  String? mahasiswaId;
  String? praktikId;
  String? rumahSakitId;
  String? statusApplikasiId;
  String? pelatihanMahasiswaId;
  DateTime? tanggalWaktuMulai;
  DateTime? tanggalWaktuSelesai;
  String? konsulenId;
  StudentLogPracticeDetail? mahasiswa;

  PracticeStudent({
    this.id,
    this.mahasiswaId,
    this.praktikId,
    this.rumahSakitId,
    this.statusApplikasiId,
    this.pelatihanMahasiswaId,
    this.tanggalWaktuMulai,
    this.tanggalWaktuSelesai,
    this.konsulenId,
    this.mahasiswa,
  });

  factory PracticeStudent.fromJson(Map<String, dynamic> json) =>
      PracticeStudent(
        id: json["id"] ?? 0,
        mahasiswaId: json["mahasiswa_id"]?.toString(),
        praktikId: json["praktik_id"]?.toString(),
        rumahSakitId: json["rumah_sakit_id"]?.toString(),
        statusApplikasiId: json["status_applikasi_id"]?.toString(),
        pelatihanMahasiswaId: json["pelatihan_mahasiswa_id"]?.toString(),
        tanggalWaktuMulai:
            json["tanggal_waktu_mulai"] == null
                ? null
                : DateTime.tryParse(json["tanggal_waktu_mulai"] ?? ''),
        tanggalWaktuSelesai:
            json["tanggal_waktu_selesai"] == null
                ? null
                : DateTime.tryParse(json["tanggal_waktu_selesai"] ?? ''),
        konsulenId: json["konsulen_id"]?.toString(),
        mahasiswa:
            json["mahasiswa"] == null
                ? StudentLogPracticeDetail.empty()
                : StudentLogPracticeDetail.fromJson(json["mahasiswa"]),
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "mahasiswa_id": mahasiswaId,
    "praktik_id": praktikId,
    "rumah_sakit_id": rumahSakitId,
    "status_applikasi_id": statusApplikasiId,
    "pelatihan_mahasiswa_id": pelatihanMahasiswaId,
    "tanggal_waktu_mulai": tanggalWaktuMulai?.toIso8601String(),
    "tanggal_waktu_selesai": tanggalWaktuSelesai?.toIso8601String(),
    "konsulen_id": konsulenId,
    "mahasiswa": mahasiswa?.toJson(),
  };

  /// ✅ versi kosong
  factory PracticeStudent.empty() => PracticeStudent(
    id: 0,
    mahasiswaId: '',
    praktikId: '',
    rumahSakitId: '',
    statusApplikasiId: '',
    pelatihanMahasiswaId: '',
    tanggalWaktuMulai: null,
    tanggalWaktuSelesai: null,
    konsulenId: '',
    mahasiswa: StudentLogPracticeDetail.empty(),
  );
}

class StudentLogPracticeDetail {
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

  StudentLogPracticeDetail({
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

  factory StudentLogPracticeDetail.fromJson(Map<String, dynamic> json) =>
      StudentLogPracticeDetail(
        id: json["id"] ?? 0,
        userId: json["user_id"]?.toString(),
        universitasId: json["universitas_id"]?.toString(),
        nama: json["nama"] ?? '',
        nik: json["nik"] ?? '',
        nim: json["nim"] ?? '',
        tempatLahir: json["tempat_lahir"] ?? '',
        jenisKelamin: json["jenis_kelamin"] ?? '',
        tanggalLahir:
            json["tanggal_lahir"] == null
                ? null
                : DateTime.tryParse(json["tanggal_lahir"] ?? ''),
        noTelp: json["no_telp"] ?? '',
        tahunAngkatan: json["tahun_angkatan"] ?? '',
        avatar: json["avatar"] ?? '',
        jurusan: json["jurusan"],
        provinceId: json["province_id"],
        cityId: json["city_id"],
        districtId: json["district_id"],
        villageId: json["village_id"],
        postalCode: json["postal_code"],
        alamat: json["alamat"] ?? '',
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
  };

  /// ✅ versi kosong
  factory StudentLogPracticeDetail.empty() => StudentLogPracticeDetail(
    id: 0,
    userId: '',
    universitasId: '',
    nama: '',
    nik: '',
    nim: '',
    tempatLahir: '',
    jenisKelamin: '',
    tanggalLahir: null,
    noTelp: '',
    tahunAngkatan: '',
    avatar: '',
    jurusan: null,
    provinceId: null,
    cityId: null,
    districtId: null,
    villageId: null,
    postalCode: null,
    alamat: '',
    statusAkademis: null,
  );
}

class Rating {
  int? id;
  String? logKegiatanPraktikId;
  String? ratingId;
  String? raterType;
  String? raterId;
  String? raterRoleName;
  Rate? rate;

  Rating({
    this.id,
    this.logKegiatanPraktikId,
    this.ratingId,
    this.raterType,
    this.raterId,
    this.raterRoleName,
    this.rate,
  });

  factory Rating.fromJson(Map<String, dynamic> json) => Rating(
    id: json["id"] ?? 0,
    logKegiatanPraktikId: json["log_kegiatan_praktik_id"]?.toString(),
    ratingId: json["rating_id"]?.toString(),
    raterType: json["rater_type"]?.toString(),
    raterId: json["rater_id"]?.toString(),
    raterRoleName: json["rater_role_name"] ?? '',
    rate: json["rate"] == null ? Rate.empty() : Rate.fromJson(json["rate"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "log_kegiatan_praktik_id": logKegiatanPraktikId,
    "rating_id": ratingId,
    "rater_type": raterType,
    "rater_id": raterId,
    "rater_role_name": raterRoleName,
    "rate": rate?.toJson(),
  };

  /// ✅ versi kosong
  factory Rating.empty() => Rating(
    id: 0,
    logKegiatanPraktikId: '',
    ratingId: '',
    raterType: '',
    raterId: '',
    raterRoleName: '',
    rate: Rate.empty(),
  );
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
    id: json["id"] ?? 0,
    name: json["name"] ?? '',
    romawiGrader: json["romawi_grader"],
    desc: json["desc"] ?? '',
    type: json["type"] ?? '',
    groub: json["groub"] ?? '',
    order: json["order"]?.toString(),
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

  /// ✅ versi kosong
  factory Rate.empty() => Rate(
    id: 0,
    name: '',
    romawiGrader: null,
    desc: '',
    type: '',
    groub: '',
    order: '',
  );
}

class Status {
  int? id;
  String? type;
  String? category;
  String? name;
  String? desc;

  Status({this.id, this.type, this.category, this.name, this.desc});

  factory Status.fromJson(Map<String, dynamic> json) => Status(
    id: json["id"] ?? 0,
    type: json["type"] ?? '',
    category: json["category"] ?? '',
    name: json["name"] ?? '',
    desc: json["desc"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type": type,
    "category": category,
    "name": name,
    "desc": desc,
  };

  /// ✅ versi kosong
  factory Status.empty() =>
      Status(id: 0, type: '', category: '', name: '', desc: '');
}

class Tindakan {
  int? id;
  String? nama;
  String? deskripsi;
  String? groupId;
  Group? group;

  Tindakan({this.id, this.nama, this.deskripsi, this.groupId, this.group});

  factory Tindakan.fromJson(Map<String, dynamic> json) => Tindakan(
    id: json["id"] ?? 0,
    nama: json["nama"] ?? '',
    deskripsi: json["deskripsi"] ?? '',
    groupId: json["group_id"]?.toString(),
    group:
        json["group"] == null ? Group.empty() : Group.fromJson(json["group"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "nama": nama,
    "deskripsi": deskripsi,
    "group_id": groupId,
    "group": group?.toJson(),
  };

  /// ✅ versi kosong
  factory Tindakan.empty() => Tindakan(
    id: 0,
    nama: '',
    deskripsi: '',
    groupId: '',
    group: Group.empty(),
  );
}

class Group {
  int? id;
  String? nama;
  String? desc;
  String? image;

  Group({this.id, this.nama, this.desc, this.image});

  factory Group.fromJson(Map<String, dynamic> json) => Group(
    id: json["id"] ?? 0,
    nama: json["nama"] ?? '',
    desc: json["desc"] ?? '',
    image: json["image"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "nama": nama,
    "desc": desc,
    "image": image,
  };

  /// ✅ versi kosong
  factory Group.empty() => Group(id: 0, nama: '', desc: '', image: '');
}
