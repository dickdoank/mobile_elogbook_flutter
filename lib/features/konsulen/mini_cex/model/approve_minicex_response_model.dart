// To parse this JSON data, do
//
//     final approveMinicexResponseModel = approveMinicexResponseModelFromJson(jsonString);

import 'dart:convert';

ApproveMinicexResponseModel approveMinicexResponseModelFromJson(String str) =>
    ApproveMinicexResponseModel.fromJson(json.decode(str));

String approveMinicexResponseModelToJson(ApproveMinicexResponseModel data) =>
    json.encode(data.toJson());

class ApproveMinicexResponseModel {
  int? status;
  String? statusMessage;
  ApproveMinicexData? data;

  ApproveMinicexResponseModel({this.status, this.statusMessage, this.data});

  factory ApproveMinicexResponseModel.fromJson(Map<String, dynamic> json) =>
      ApproveMinicexResponseModel(
        status: json["status"],
        statusMessage: json["statusMessage"],
        data:
            json["data"] == null
                ? null
                : ApproveMinicexData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "data": data?.toJson(),
  };
}

class ApproveMinicexData {
  int? id;
  String? pelatihanMahasiswaId;
  String? mahasiswaId;
  String? konsulenId;
  int? statusId;
  String? pasienId;
  String? divisiUjianId;
  String? departementId;
  String? focusUjianId;
  String? namaUjian;
  DateTime? tanggalWaktuDiajukan;
  DateTime? estimateTanggalWaktuDilakukan;
  DateTime? tanggalWaktuDisetujui;
  dynamic tanggalWaktuDilakukan;
  dynamic tanggalWaktuSelesai;
  String? desc;
  String? slug;
  String? curentUserRole;
  NotificationResult? notificationResult;
  List<LevelOfComplexity>? levelOfComplexity;
  List<LevelOfComplexity>? satisfying;
  PelatihanMahasiswa? pelatihanMahasiswa;
  Mahasiswa? mahasiswa;
  Konsulen? konsulen;
  Status? status;
  Pasien? pasien;
  Departement? divisi;
  Departement? departement;
  Departement? focus;
  List<Penilaian>? penilaian;

  ApproveMinicexData({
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
    this.curentUserRole,
    this.notificationResult,
    this.levelOfComplexity,
    this.satisfying,
    this.pelatihanMahasiswa,
    this.mahasiswa,
    this.konsulen,
    this.status,
    this.pasien,
    this.divisi,
    this.departement,
    this.focus,
    this.penilaian,
  });

  factory ApproveMinicexData.fromJson(
    Map<String, dynamic> json,
  ) => ApproveMinicexData(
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
        json["tanggal_waktu_diajukan"] == null
            ? null
            : DateTime.parse(json["tanggal_waktu_diajukan"]),
    estimateTanggalWaktuDilakukan:
        json["estimate_tanggal_waktu_dilakukan"] == null
            ? null
            : DateTime.parse(json["estimate_tanggal_waktu_dilakukan"]),
    tanggalWaktuDisetujui:
        json["tanggal_waktu_disetujui"] == null
            ? null
            : DateTime.parse(json["tanggal_waktu_disetujui"]),
    tanggalWaktuDilakukan: json["tanggal_waktu_dilakukan"],
    tanggalWaktuSelesai: json["tanggal_waktu_selesai"],
    desc: json["desc"],
    slug: json["slug"],
    curentUserRole: json["curentUserRole"],
    notificationResult:
        json["notificationResult"] == null
            ? null
            : NotificationResult.fromJson(json["notificationResult"]),
    levelOfComplexity:
        json["level_of_complexity"] == null
            ? []
            : List<LevelOfComplexity>.from(
              json["level_of_complexity"]!.map(
                (x) => LevelOfComplexity.fromJson(x),
              ),
            ),
    satisfying:
        json["satisfying"] == null
            ? []
            : List<LevelOfComplexity>.from(
              json["satisfying"]!.map((x) => LevelOfComplexity.fromJson(x)),
            ),
    pelatihanMahasiswa:
        json["pelatihan_mahasiswa"] == null
            ? null
            : PelatihanMahasiswa.fromJson(json["pelatihan_mahasiswa"]),
    mahasiswa:
        json["mahasiswa"] == null
            ? null
            : Mahasiswa.fromJson(json["mahasiswa"]),
    konsulen:
        json["konsulen"] == null ? null : Konsulen.fromJson(json["konsulen"]),
    status: json["status"] == null ? null : Status.fromJson(json["status"]),
    pasien: json["pasien"] == null ? null : Pasien.fromJson(json["pasien"]),
    divisi:
        json["divisi"] == null ? null : Departement.fromJson(json["divisi"]),
    departement:
        json["departement"] == null
            ? null
            : Departement.fromJson(json["departement"]),
    focus: json["focus"] == null ? null : Departement.fromJson(json["focus"]),
    penilaian:
        json["penilaian"] == null
            ? []
            : List<Penilaian>.from(
              json["penilaian"]!.map((x) => Penilaian.fromJson(x)),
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
    "tanggal_waktu_diajukan": tanggalWaktuDiajukan?.toIso8601String(),
    "estimate_tanggal_waktu_dilakukan":
        estimateTanggalWaktuDilakukan?.toIso8601String(),
    "tanggal_waktu_disetujui": tanggalWaktuDisetujui?.toIso8601String(),
    "tanggal_waktu_dilakukan": tanggalWaktuDilakukan,
    "tanggal_waktu_selesai": tanggalWaktuSelesai,
    "desc": desc,
    "slug": slug,
    "curentUserRole": curentUserRole,
    "notificationResult": notificationResult?.toJson(),
    "level_of_complexity":
        levelOfComplexity == null
            ? []
            : List<dynamic>.from(levelOfComplexity!.map((x) => x.toJson())),
    "satisfying":
        satisfying == null
            ? []
            : List<dynamic>.from(satisfying!.map((x) => x.toJson())),
    "pelatihan_mahasiswa": pelatihanMahasiswa?.toJson(),
    "mahasiswa": mahasiswa?.toJson(),
    "konsulen": konsulen?.toJson(),
    "status": status?.toJson(),
    "pasien": pasien?.toJson(),
    "divisi": divisi?.toJson(),
    "departement": departement?.toJson(),
    "focus": focus?.toJson(),
    "penilaian":
        penilaian == null
            ? []
            : List<dynamic>.from(penilaian!.map((x) => x.toJson())),
  };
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
  Sender? rater;
  Rate? rate;

  LevelOfComplexity({
    this.id,
    this.ratingId,
    this.ujianId,
    this.raterRole,
    this.raterType,
    this.raterId,
    this.rater,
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
        rater: json["rater"] == null ? null : Sender.fromJson(json["rater"]),
        rate: json["rate"] == null ? null : Rate.fromJson(json["rate"]),
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "rating_id": ratingId,
    "ujian_id": ujianId,
    "rater_role": raterRole,
    "rater_type": raterType,
    "rater_id": raterId,
    "rater": rater?.toJson(),
    "rate": rate?.toJson(),
  };
}

class Rate {
  int? id;
  String? name;
  String? romawiGrader;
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

class Sender {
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

  Sender({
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

  factory Sender.fromJson(Map<String, dynamic> json) => Sender(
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

class NotificationResult {
  int? userId;
  int? typeId;
  String? name;
  String? message;
  String? payload;
  String? mobileTarget;
  String? webTarget;
  int? id;
  FcmResults? fcmResults;
  MailResults? mailResults;
  Sender? sender;
  List<Sender>? receivers;

  NotificationResult({
    this.userId,
    this.typeId,
    this.name,
    this.message,
    this.payload,
    this.mobileTarget,
    this.webTarget,
    this.id,
    this.fcmResults,
    this.mailResults,
    this.sender,
    this.receivers,
  });

  factory NotificationResult.fromJson(Map<String, dynamic> json) =>
      NotificationResult(
        userId: json["user_id"],
        typeId: json["type_id"],
        name: json["name"],
        message: json["message"],
        payload: json["payload"],
        mobileTarget: json["mobile_target"],
        webTarget: json["web_target"],
        id: json["id"],
        fcmResults:
            json["fcm_results"] == null
                ? null
                : FcmResults.fromJson(json["fcm_results"]),
        mailResults:
            json["mailResults"] == null
                ? null
                : MailResults.fromJson(json["mailResults"]),
        sender: json["sender"] == null ? null : Sender.fromJson(json["sender"]),
        receivers:
            json["receivers"] == null
                ? []
                : List<Sender>.from(
                  json["receivers"]!.map((x) => Sender.fromJson(x)),
                ),
      );

  Map<String, dynamic> toJson() => {
    "user_id": userId,
    "type_id": typeId,
    "name": name,
    "message": message,
    "payload": payload,
    "mobile_target": mobileTarget,
    "web_target": webTarget,
    "id": id,
    "fcm_results": fcmResults?.toJson(),
    "mailResults": mailResults?.toJson(),
    "sender": sender?.toJson(),
    "receivers":
        receivers == null
            ? []
            : List<dynamic>.from(receivers!.map((x) => x.toJson())),
  };
}

class FcmResults {
  The62? the62;

  FcmResults({this.the62});

  factory FcmResults.fromJson(Map<String, dynamic> json) =>
      FcmResults(the62: json["62"] == null ? null : The62.fromJson(json["62"]));

  Map<String, dynamic> toJson() => {"62": the62?.toJson()};
}

class The62 {
  int? success;
  int? failure;
  List<Result>? results;

  The62({this.success, this.failure, this.results});

  factory The62.fromJson(Map<String, dynamic> json) => The62(
    success: json["success"],
    failure: json["failure"],
    results:
        json["results"] == null
            ? []
            : List<Result>.from(
              json["results"]!.map((x) => Result.fromJson(x)),
            ),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "failure": failure,
    "results":
        results == null
            ? []
            : List<dynamic>.from(results!.map((x) => x.toJson())),
  };
}

class Result {
  String? fcmToken;
  String? status;
  Response? response;
  int? httpStatus;

  Result({this.fcmToken, this.status, this.response, this.httpStatus});

  factory Result.fromJson(Map<String, dynamic> json) => Result(
    fcmToken: json["fcm_token"],
    status: json["status"],
    response:
        json["response"] == null ? null : Response.fromJson(json["response"]),
    httpStatus: json["http_status"],
  );

  Map<String, dynamic> toJson() => {
    "fcm_token": fcmToken,
    "status": status,
    "response": response?.toJson(),
    "http_status": httpStatus,
  };
}

class Response {
  String? name;

  Response({this.name});

  factory Response.fromJson(Map<String, dynamic> json) =>
      Response(name: json["name"]);

  Map<String, dynamic> toJson() => {"name": name};
}

class MailResults {
  String? osaragihYahooCom;

  MailResults({this.osaragihYahooCom});

  factory MailResults.fromJson(Map<String, dynamic> json) =>
      MailResults(osaragihYahooCom: json["osaragih@yahoo.com"]);

  Map<String, dynamic> toJson() => {"osaragih@yahoo.com": osaragihYahooCom};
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

class Penilaian {
  int? id;
  String? ujianId;
  String? mahasiswaId;
  String? konsulenId;
  String? penilaianId;
  String? nilaiId;
  String? observationDuration;
  String? feedbackDuration;
  ItemPenilaian? itemPenilaian;
  Rate? nilai;

  Penilaian({
    this.id,
    this.ujianId,
    this.mahasiswaId,
    this.konsulenId,
    this.penilaianId,
    this.nilaiId,
    this.observationDuration,
    this.feedbackDuration,
    this.itemPenilaian,
    this.nilai,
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
    itemPenilaian:
        json["item_penilaian"] == null
            ? null
            : ItemPenilaian.fromJson(json["item_penilaian"]),
    nilai: json["nilai"] == null ? null : Rate.fromJson(json["nilai"]),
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
    "item_penilaian": itemPenilaian?.toJson(),
    "nilai": nilai?.toJson(),
  };
}

class ItemPenilaian {
  int? id;
  String? nama;
  String? deskripsi;
  String? kategori;

  ItemPenilaian({this.id, this.nama, this.deskripsi, this.kategori});

  factory ItemPenilaian.fromJson(Map<String, dynamic> json) => ItemPenilaian(
    id: json["id"],
    nama: json["nama"],
    deskripsi: json["deskripsi"],
    kategori: json["kategori"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "nama": nama,
    "deskripsi": deskripsi,
    "kategori": kategori,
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
