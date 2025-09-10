// To parse this JSON data, do
//
//   final model = AcceptEpaAssesmentKonsulenResponseModel.fromJson(jsonMap);
//   // atau
//   final model = acceptEpaAssesmentKonsulenResponseModelFromJson(jsonString);

import 'dart:convert';

AcceptEpaAssesmentKonsulenResponseModel
acceptEpaAssesmentKonsulenResponseModelFromJson(String str) =>
    AcceptEpaAssesmentKonsulenResponseModel.fromJson(json.decode(str));

String acceptEpaAssesmentKonsulenResponseModelToJson(
  AcceptEpaAssesmentKonsulenResponseModel data,
) => json.encode(data.toJson());

T? _as<T>(dynamic v) => v is T ? v : null;

DateTime? _parseDate(dynamic v) {
  if (v == null) return null;
  if (v is DateTime) return v;
  return DateTime.tryParse(v.toString());
}

class AcceptEpaAssesmentKonsulenResponseModel {
  int? status;
  String? statusMessage;
  AcceptEpaAssesmentKonsuleResponseData? data;

  AcceptEpaAssesmentKonsulenResponseModel({
    this.status,
    this.statusMessage,
    this.data,
  });

  /// SAFE EMPTY
  factory AcceptEpaAssesmentKonsulenResponseModel.empty() =>
      AcceptEpaAssesmentKonsulenResponseModel(
        status: 0,
        statusMessage: '',
        data: AcceptEpaAssesmentKonsuleResponseData.empty(),
      );

  factory AcceptEpaAssesmentKonsulenResponseModel.fromJson(
    Map<String, dynamic>? json,
  ) => AcceptEpaAssesmentKonsulenResponseModel(
    status:
        _as<int>(json?["status"]) ?? int.tryParse("${json?["status"] ?? ""}"),
    statusMessage: json?["statusMessage"]?.toString(),
    data:
        (json?["data"] is Map<String, dynamic>)
            ? AcceptEpaAssesmentKonsuleResponseData.fromJson(
              json?["data"] as Map<String, dynamic>,
            )
            : AcceptEpaAssesmentKonsuleResponseData.empty(),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "data": data?.toJson(),
  };
}

class AcceptEpaAssesmentKonsuleResponseData {
  int? id;
  String? mahasiswaPraktikId;
  int? statusId;
  String? tindakanId;
  String? konsulenId;
  String? namaKegiatan;
  String? deskripsi;
  DateTime? tanggalWaktuLog;
  String? nilai;
  dynamic deskripsiNilai;
  String? medicalRecordNumber;
  String? patientName;
  String? selfReflection;
  dynamic notificationResults;
  Konsulen? konsulen;
  MahasiswaPraktik? mahasiswaPraktik;
  Status? status;
  Tindakan? tindakan;
  List<Rating>? rating;

  AcceptEpaAssesmentKonsuleResponseData({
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
    this.notificationResults,
    this.konsulen,
    this.mahasiswaPraktik,
    this.status,
    this.tindakan,
    this.rating,
  });

  /// SAFE EMPTY
  factory AcceptEpaAssesmentKonsuleResponseData.empty() =>
      AcceptEpaAssesmentKonsuleResponseData(
        id: 0,
        mahasiswaPraktikId: '',
        statusId: 0,
        tindakanId: '',
        konsulenId: '',
        namaKegiatan: '',
        deskripsi: '',
        tanggalWaktuLog: null,
        nilai: '',
        deskripsiNilai: null,
        medicalRecordNumber: '',
        patientName: '',
        selfReflection: '',
        notificationResults: null,
        konsulen: Konsulen.empty(),
        mahasiswaPraktik: MahasiswaPraktik.empty(),
        status: Status.empty(),
        tindakan: Tindakan.empty(),
        rating: const <Rating>[],
      );

  factory AcceptEpaAssesmentKonsuleResponseData.fromJson(
    Map<String, dynamic>? json,
  ) => AcceptEpaAssesmentKonsuleResponseData(
    id: _as<int>(json?["id"]) ?? int.tryParse("${json?["id"] ?? ""}"),
    mahasiswaPraktikId: json?["mahasiswa_praktik_id"]?.toString(),
    statusId:
        _as<int>(json?["status_id"]) ??
        int.tryParse("${json?["status_id"] ?? ""}"),
    tindakanId: json?["tindakan_id"]?.toString(),
    konsulenId: json?["konsulen_id"]?.toString(),
    namaKegiatan: json?["nama_kegiatan"]?.toString(),
    deskripsi: json?["deskripsi"],
    tanggalWaktuLog: _parseDate(json?["tanggal_waktu_log"]),
    nilai: json?["nilai"]?.toString(),
    deskripsiNilai: json?["deskripsi_nilai"],
    medicalRecordNumber: json?["medical_record_number"]?.toString(),
    patientName: json?["patient_name"]?.toString(),
    selfReflection: json?["self_reflection"]?.toString(),
    notificationResults: json?["notificationResults"],
    konsulen:
        (json?["konsulen"] is Map<String, dynamic>)
            ? Konsulen.fromJson(json?["konsulen"] as Map<String, dynamic>)
            : Konsulen.empty(),
    mahasiswaPraktik:
        (json?["mahasiswa_praktik"] is Map<String, dynamic>)
            ? MahasiswaPraktik.fromJson(
              json?["mahasiswa_praktik"] as Map<String, dynamic>,
            )
            : MahasiswaPraktik.empty(),
    status:
        (json?["status"] is Map<String, dynamic>)
            ? Status.fromJson(json?["status"] as Map<String, dynamic>)
            : Status.empty(),
    tindakan:
        (json?["tindakan"] is Map<String, dynamic>)
            ? Tindakan.fromJson(json?["tindakan"] as Map<String, dynamic>)
            : Tindakan.empty(),
    rating:
        (json?["rating"] is List)
            ? (json?["rating"] as List)
                .whereType<Map<String, dynamic>>()
                .map((e) => Rating.fromJson(e))
                .toList()
            : <Rating>[],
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
    "notificationResults": notificationResults,
    "konsulen": konsulen?.toJson(),
    "mahasiswa_praktik": mahasiswaPraktik?.toJson(),
    "status": status?.toJson(),
    "tindakan": tindakan?.toJson(),
    "rating": (rating ?? const <Rating>[]).map((x) => x.toJson()).toList(),
  };
}

class Konsulen {
  int? id;
  Nam? nama;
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

  factory Konsulen.empty() => Konsulen(
    id: 0,
    nama: null,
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

  factory Konsulen.fromJson(Map<String, dynamic>? json) => Konsulen(
    id: _as<int>(json?["id"]) ?? int.tryParse("${json?["id"] ?? ""}"),
    nama: namValues.map[json?["nama"]?.toString()],
    kode: json?["kode"]?.toString(),
    kodeBpjs: json?["kode_bpjs"]?.toString(),
    lulusan: json?["lulusan"]?.toString(),
    spesialisasi: json?["spesialisasi"]?.toString(),
    avatar: json?["avatar"]?.toString(),
    nik: json?["nik"],
    nip: json?["nip"]?.toString(),
    userId: json?["user_id"]?.toString(),
    alamat: json?["alamat"]?.toString(),
    postalCode: json?["postal_code"],
    villageId: json?["village_id"],
    districtId: json?["district_id"],
    cityId: json?["city_id"],
    provinceId: json?["province_id"],
    noTelp: json?["no_telp"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "nama": nama == null ? null : namValues.reverse[nama],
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

enum Nam { ANDI_NUGRAHA_S_PT_U, LINTANG_WIBOWO }

final namValues = EnumValues({
  "Andi Nugraha S.PT. U": Nam.ANDI_NUGRAHA_S_PT_U,
  "Lintang Wibowo": Nam.LINTANG_WIBOWO,
});

class MahasiswaPraktik {
  int? id;
  String? mahasiswaId;
  String? praktikId;
  dynamic rumahSakitId;
  String? statusApplikasiId;
  String? pelatihanMahasiswaId;
  DateTime? tanggalWaktuMulai;
  DateTime? tanggalWaktuSelesai;
  String? konsulenId;

  MahasiswaPraktik({
    this.id,
    this.mahasiswaId,
    this.praktikId,
    this.rumahSakitId,
    this.statusApplikasiId,
    this.pelatihanMahasiswaId,
    this.tanggalWaktuMulai,
    this.tanggalWaktuSelesai,
    this.konsulenId,
  });

  factory MahasiswaPraktik.empty() => MahasiswaPraktik(
    id: 0,
    mahasiswaId: '',
    praktikId: '',
    rumahSakitId: null,
    statusApplikasiId: '',
    pelatihanMahasiswaId: '',
    tanggalWaktuMulai: null,
    tanggalWaktuSelesai: null,
    konsulenId: '',
  );

  factory MahasiswaPraktik.fromJson(Map<String, dynamic>? json) =>
      MahasiswaPraktik(
        id: _as<int>(json?["id"]) ?? int.tryParse("${json?["id"] ?? ""}"),
        mahasiswaId: json?["mahasiswa_id"]?.toString(),
        praktikId: json?["praktik_id"]?.toString(),
        rumahSakitId: json?["rumah_sakit_id"],
        statusApplikasiId: json?["status_applikasi_id"]?.toString(),
        pelatihanMahasiswaId: json?["pelatihan_mahasiswa_id"]?.toString(),
        tanggalWaktuMulai: _parseDate(json?["tanggal_waktu_mulai"]),
        tanggalWaktuSelesai: _parseDate(json?["tanggal_waktu_selesai"]),
        konsulenId: json?["konsulen_id"]?.toString(),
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
  };
}

class Rating {
  int? id;
  String? logKegiatanPraktikId;
  String? ratingId;
  RaterType? raterType;
  String? raterId;
  RaterRoleName? raterRoleName;
  Rater? rater;
  Rate? rate;

  Rating({
    this.id,
    this.logKegiatanPraktikId,
    this.ratingId,
    this.raterType,
    this.raterId,
    this.raterRoleName,
    this.rater,
    this.rate,
  });

  factory Rating.fromJson(Map<String, dynamic>? json) => Rating(
    id: _as<int>(json?["id"]) ?? int.tryParse("${json?["id"] ?? ""}"),
    logKegiatanPraktikId: json?["log_kegiatan_praktik_id"]?.toString(),
    ratingId: json?["rating_id"]?.toString(),
    raterType: raterTypeValues.map[json?["rater_type"]?.toString()],
    raterId: json?["rater_id"]?.toString(),
    raterRoleName:
        raterRoleNameValues.map[json?["rater_role_name"]?.toString()],
    rater:
        (json?["rater"] is Map<String, dynamic>)
            ? Rater.fromJson(json?["rater"] as Map<String, dynamic>)
            : null,
    rate:
        (json?["rate"] is Map<String, dynamic>)
            ? Rate.fromJson(json?["rate"] as Map<String, dynamic>)
            : null,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "log_kegiatan_praktik_id": logKegiatanPraktikId,
    "rating_id": ratingId,
    "rater_type": raterType == null ? null : raterTypeValues.reverse[raterType],
    "rater_id": raterId,
    "rater_role_name":
        raterRoleName == null
            ? null
            : raterRoleNameValues.reverse[raterRoleName],
    "rater": rater?.toJson(),
    "rate": rate?.toJson(),
  };
}

class Rate {
  int? id;
  Name? name;
  dynamic romawiGrader;
  String? desc;
  Type? type;
  Groub? groub;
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

  factory Rate.fromJson(Map<String, dynamic>? json) => Rate(
    id: _as<int>(json?["id"]) ?? int.tryParse("${json?["id"] ?? ""}"),
    name: nameValues.map[json?["name"]?.toString()],
    romawiGrader: json?["romawi_grader"],
    desc: json?["desc"]?.toString(),
    type: typeValues.map[json?["type"]?.toString()],
    groub: groubValues.map[json?["groub"]?.toString()],
    order: json?["order"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name == null ? null : nameValues.reverse[name],
    "romawi_grader": romawiGrader,
    "desc": desc,
    "type": type == null ? null : typeValues.reverse[type],
    "groub": groub == null ? null : groubValues.reverse[groub],
    "order": order,
  };
}

enum Groub { CLINICAL_SKILL, ENTRUSTMENT_LEVEL }

final groubValues = EnumValues({
  "clinical-skill": Groub.CLINICAL_SKILL,
  "entrustment-level": Groub.ENTRUSTMENT_LEVEL,
});

enum Name { CAN_TEACH_OTHER, COMPLEX, INDIRECT_SUPERVISION }

final nameValues = EnumValues({
  "Can Teach-Other": Name.CAN_TEACH_OTHER,
  "Complex": Name.COMPLEX,
  "Indirect Supervision": Name.INDIRECT_SUPERVISION,
});

enum Type { DIFFICULTY, ENTRUSTMENT }

final typeValues = EnumValues({
  "difficulty": Type.DIFFICULTY,
  "entrustment": Type.ENTRUSTMENT,
});

class Rater {
  int? id;
  Nam? name;
  Username? username;
  Email? email;
  String? status;
  String? loginStatus;
  DateTime? lastLogin;
  dynamic verificationAt;
  String? verificationCode;
  String? langId;
  DateTime? createdAt;
  DateTime? updatedAt;
  dynamic logoutTime;

  Rater({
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

  factory Rater.fromJson(Map<String, dynamic>? json) => Rater(
    id: _as<int>(json?["id"]) ?? int.tryParse("${json?["id"] ?? ""}"),
    name: namValues.map[json?["name"]?.toString()],
    username: usernameValues.map[json?["username"]?.toString()],
    email: emailValues.map[json?["email"]?.toString()],
    status: json?["status"]?.toString(),
    loginStatus: json?["login_status"]?.toString(),
    lastLogin: _parseDate(json?["last_login"]),
    verificationAt: json?["verification_at"],
    verificationCode: json?["verification_code"]?.toString(),
    langId: json?["lang_id"]?.toString(),
    createdAt: _parseDate(json?["created_at"]),
    updatedAt: _parseDate(json?["updated_at"]),
    logoutTime: json?["logout_time"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name == null ? null : namValues.reverse[name],
    "username": username == null ? null : usernameValues.reverse[username],
    "email": email == null ? null : emailValues.reverse[email],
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

enum Email { APBATECH5_GMAIL_COM, FYOLANDA_PD_CO_ID }

final emailValues = EnumValues({
  "apbatech5@gmail.com": Email.APBATECH5_GMAIL_COM,
  "fyolanda@pd.co.id": Email.FYOLANDA_PD_CO_ID,
});

enum Username { ANDINUGRAHA, B879033482 }

final usernameValues = EnumValues({
  "andinugraha": Username.ANDINUGRAHA,
  "B879033482": Username.B879033482,
});

enum RaterRoleName { KONSULEN, MAHASISWA_PPDS }

final raterRoleNameValues = EnumValues({
  "Konsulen": RaterRoleName.KONSULEN,
  "Mahasiswa / PPDS": RaterRoleName.MAHASISWA_PPDS,
});

enum RaterType { APP_MODELS_AUTH_USER }

final raterTypeValues = EnumValues({
  "App\\Models\\Auth\\User": RaterType.APP_MODELS_AUTH_USER,
});

class Status {
  int? id;
  String? type;
  String? category;
  String? name;
  String? desc;

  Status({this.id, this.type, this.category, this.name, this.desc});

  factory Status.empty() =>
      Status(id: 0, type: '', category: '', name: '', desc: '');

  factory Status.fromJson(Map<String, dynamic>? json) => Status(
    id: _as<int>(json?["id"]) ?? int.tryParse("${json?["id"] ?? ""}"),
    type: json?["type"]?.toString(),
    category: json?["category"]?.toString(),
    name: json?["name"]?.toString(),
    desc: json?["desc"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type": type,
    "category": category,
    "name": name,
    "desc": desc,
  };
}

class Tindakan {
  int? id;
  String? nama;
  String? deskripsi;
  String? groupId;

  Tindakan({this.id, this.nama, this.deskripsi, this.groupId});

  factory Tindakan.empty() =>
      Tindakan(id: 0, nama: '', deskripsi: '', groupId: '');

  factory Tindakan.fromJson(Map<String, dynamic>? json) => Tindakan(
    id: _as<int>(json?["id"]) ?? int.tryParse("${json?["id"] ?? ""}"),
    nama: json?["nama"]?.toString(),
    deskripsi: json?["deskripsi"]?.toString(),
    groupId: json?["group_id"]?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "nama": nama,
    "deskripsi": deskripsi,
    "group_id": groupId,
  };
}

/// ===== Enum helper =====
class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
