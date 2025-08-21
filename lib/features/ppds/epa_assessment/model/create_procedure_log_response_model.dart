// To parse this JSON data, do
//
//     final createProcedureLog = createProcedureLogFromJson(jsonString);

import 'dart:convert';

CreateProcedureLogResponseModel createProcedureLogFromJson(String str) =>
    CreateProcedureLogResponseModel.fromJson(json.decode(str));

String createProcedureLogToJson(CreateProcedureLogResponseModel data) =>
    json.encode(data.toJson());

class CreateProcedureLogResponseModel {
  int status;
  String statusMessage;
  CreateProcedureLogData data;

  CreateProcedureLogResponseModel({
    required this.status,
    required this.statusMessage,
    required this.data,
  });

  factory CreateProcedureLogResponseModel.fromJson(Map<String, dynamic> json) =>
      CreateProcedureLogResponseModel(
        status: json["status"],
        statusMessage: json["statusMessage"],
        data: CreateProcedureLogData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "data": data.toJson(),
  };
}

class CreateProcedureLogData {
  int mahasiswaPraktikId;
  String statusId;
  int tindakanId;
  int konsulenId;
  String deskripsi;
  DateTime tanggalWaktuLog;
  String namaKegiatan;
  String medicalRecordNumber;
  String patientName;
  String selfReflection;
  int id;
  NotificationsResults notificationsResults;
  PracticumStudentModel mahasiswaPraktik;
  Status status;
  Tindakan tindakan;
  Konsulen konsulen;
  List<Rating> rating;

  CreateProcedureLogData({
    required this.mahasiswaPraktikId,
    required this.statusId,
    required this.tindakanId,
    required this.konsulenId,
    required this.deskripsi,
    required this.tanggalWaktuLog,
    required this.namaKegiatan,
    required this.medicalRecordNumber,
    required this.patientName,
    required this.selfReflection,
    required this.id,
    required this.notificationsResults,
    required this.mahasiswaPraktik,
    required this.status,
    required this.tindakan,
    required this.konsulen,
    required this.rating,
  });

  factory CreateProcedureLogData.fromJson(
    Map<String, dynamic> json,
  ) => CreateProcedureLogData(
    mahasiswaPraktikId: json["mahasiswa_praktik_id"],
    statusId: json["status_id"],
    tindakanId: json["tindakan_id"],
    konsulenId: json["konsulen_id"],
    deskripsi: json["deskripsi"],
    tanggalWaktuLog: DateTime.parse(json["tanggal_waktu_log"]),
    namaKegiatan: json["nama_kegiatan"],
    medicalRecordNumber: json["medical_record_number"],
    patientName: json["patient_name"],
    selfReflection: json["self_reflection"],
    id: json["id"],
    notificationsResults: NotificationsResults.fromJson(
      json["notificationsResults"],
    ),
    mahasiswaPraktik: PracticumStudentModel.fromJson(json["mahasiswa_praktik"]),
    status: Status.fromJson(json["status"]),
    tindakan: Tindakan.fromJson(json["tindakan"]),
    konsulen: Konsulen.fromJson(json["konsulen"]),
    rating: List<Rating>.from(json["rating"].map((x) => Rating.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "mahasiswa_praktik_id": mahasiswaPraktikId,
    "status_id": statusId,
    "tindakan_id": tindakanId,
    "konsulen_id": konsulenId,
    "deskripsi": deskripsi,
    "tanggal_waktu_log": tanggalWaktuLog.toIso8601String(),
    "nama_kegiatan": namaKegiatan,
    "medical_record_number": medicalRecordNumber,
    "patient_name": patientName,
    "self_reflection": selfReflection,
    "id": id,
    "notificationsResults": notificationsResults.toJson(),
    "mahasiswa_praktik": mahasiswaPraktik.toJson(),
    "status": status.toJson(),
    "tindakan": tindakan.toJson(),
    "konsulen": konsulen.toJson(),
    "rating": List<dynamic>.from(rating.map((x) => x.toJson())),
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
  dynamic nik;
  String nip;
  String userId;
  String alamat;
  dynamic postalCode;
  dynamic villageId;
  dynamic districtId;
  dynamic cityId;
  dynamic provinceId;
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

class PracticumStudentModel {
  int id;
  String mahasiswaId;
  String praktikId;
  String rumahSakitId;
  String statusApplikasiId;
  String pelatihanMahasiswaId;
  DateTime tanggalWaktuMulai;
  DateTime tanggalWaktuSelesai;
  String konsulenId;

  PracticumStudentModel({
    required this.id,
    required this.mahasiswaId,
    required this.praktikId,
    required this.rumahSakitId,
    required this.statusApplikasiId,
    required this.pelatihanMahasiswaId,
    required this.tanggalWaktuMulai,
    required this.tanggalWaktuSelesai,
    required this.konsulenId,
  });

  factory PracticumStudentModel.fromJson(Map<String, dynamic> json) =>
      PracticumStudentModel(
        id: json["id"],
        mahasiswaId: json["mahasiswa_id"],
        praktikId: json["praktik_id"],
        rumahSakitId: json["rumah_sakit_id"],
        statusApplikasiId: json["status_applikasi_id"],
        pelatihanMahasiswaId: json["pelatihan_mahasiswa_id"],
        tanggalWaktuMulai: DateTime.parse(json["tanggal_waktu_mulai"]),
        tanggalWaktuSelesai: DateTime.parse(json["tanggal_waktu_selesai"]),
        konsulenId: json["konsulen_id"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "mahasiswa_id": mahasiswaId,
    "praktik_id": praktikId,
    "rumah_sakit_id": rumahSakitId,
    "status_applikasi_id": statusApplikasiId,
    "pelatihan_mahasiswa_id": pelatihanMahasiswaId,
    "tanggal_waktu_mulai": tanggalWaktuMulai.toIso8601String(),
    "tanggal_waktu_selesai": tanggalWaktuSelesai.toIso8601String(),
    "konsulen_id": konsulenId,
  };
}

class NotificationsResults {
  int userId;
  int typeId;
  String name;
  String message;
  String payload;
  String mobileTarget;
  String webTarget;
  int id;
  FcmResults fcmResults;
  MailResults mailResults;
  Sender sender;
  List<Sender> receivers;

  NotificationsResults({
    required this.userId,
    required this.typeId,
    required this.name,
    required this.message,
    required this.payload,
    required this.mobileTarget,
    required this.webTarget,
    required this.id,
    required this.fcmResults,
    required this.mailResults,
    required this.sender,
    required this.receivers,
  });

  factory NotificationsResults.fromJson(Map<String, dynamic> json) =>
      NotificationsResults(
        userId: json["user_id"],
        typeId: json["type_id"],
        name: json["name"],
        message: json["message"],
        payload: json["payload"],
        mobileTarget: json["mobile_target"],
        webTarget: json["web_target"],
        id: json["id"],
        fcmResults: FcmResults.fromJson(json["fcm_results"]),
        mailResults: MailResults.fromJson(json["mailResults"]),
        sender: Sender.fromJson(json["sender"]),
        receivers: List<Sender>.from(
          json["receivers"].map((x) => Sender.fromJson(x)),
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
    "fcm_results": fcmResults.toJson(),
    "mailResults": mailResults.toJson(),
    "sender": sender.toJson(),
    "receivers": List<dynamic>.from(receivers.map((x) => x.toJson())),
  };
}

class FcmResults {
  The104 the104;

  FcmResults({required this.the104});

  factory FcmResults.fromJson(Map<String, dynamic> json) =>
      FcmResults(the104: The104.fromJson(json["104"]));

  Map<String, dynamic> toJson() => {"104": the104.toJson()};
}

class The104 {
  int success;
  int failure;
  List<Result> results;

  The104({required this.success, required this.failure, required this.results});

  factory The104.fromJson(Map<String, dynamic> json) => The104(
    success: json["success"],
    failure: json["failure"],
    results: List<Result>.from(json["results"].map((x) => Result.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "failure": failure,
    "results": List<dynamic>.from(results.map((x) => x.toJson())),
  };
}

class Result {
  String fcmToken;
  String status;
  ResultError? error;
  int httpStatus;
  Response? response;

  Result({
    required this.fcmToken,
    required this.status,
    this.error,
    required this.httpStatus,
    this.response,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
    fcmToken: json["fcm_token"],
    status: json["status"],
    error: json["error"] == null ? null : ResultError.fromJson(json["error"]),
    httpStatus: json["http_status"],
    response:
        json["response"] == null ? null : Response.fromJson(json["response"]),
  );

  Map<String, dynamic> toJson() => {
    "fcm_token": fcmToken,
    "status": status,
    "error": error?.toJson(),
    "http_status": httpStatus,
    "response": response?.toJson(),
  };
}

class ResultError {
  ErrorError error;

  ResultError({required this.error});

  factory ResultError.fromJson(Map<String, dynamic> json) =>
      ResultError(error: ErrorError.fromJson(json["error"]));

  Map<String, dynamic> toJson() => {"error": error.toJson()};
}

class ErrorError {
  int code;
  String message;
  String status;
  List<Detail> details;

  ErrorError({
    required this.code,
    required this.message,
    required this.status,
    required this.details,
  });

  factory ErrorError.fromJson(Map<String, dynamic> json) => ErrorError(
    code: json["code"],
    message: json["message"],
    status: json["status"],
    details: List<Detail>.from(json["details"].map((x) => Detail.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "code": code,
    "message": message,
    "status": status,
    "details": List<dynamic>.from(details.map((x) => x.toJson())),
  };
}

class Detail {
  String type;
  String errorCode;

  Detail({required this.type, required this.errorCode});

  factory Detail.fromJson(Map<String, dynamic> json) =>
      Detail(type: json["@type"], errorCode: json["errorCode"]);

  Map<String, dynamic> toJson() => {"@type": type, "errorCode": errorCode};
}

class Response {
  String name;

  Response({required this.name});

  factory Response.fromJson(Map<String, dynamic> json) =>
      Response(name: json["name"]);

  Map<String, dynamic> toJson() => {"name": name};
}

class MailResults {
  String apbatech5GmailCom;

  MailResults({required this.apbatech5GmailCom});

  factory MailResults.fromJson(Map<String, dynamic> json) =>
      MailResults(apbatech5GmailCom: json["apbatech5@gmail.com"]);

  Map<String, dynamic> toJson() => {"apbatech5@gmail.com": apbatech5GmailCom};
}

class Sender {
  int id;
  String name;
  String username;
  String email;
  String status;
  String loginStatus;
  DateTime lastLogin;
  dynamic verificationAt;
  String? verificationCode;
  String langId;
  DateTime createdAt;
  DateTime updatedAt;
  dynamic logoutTime;

  Sender({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.status,
    required this.loginStatus,
    required this.lastLogin,
    required this.verificationAt,
    required this.verificationCode,
    required this.langId,
    required this.createdAt,
    required this.updatedAt,
    required this.logoutTime,
  });

  factory Sender.fromJson(Map<String, dynamic> json) => Sender(
    id: json["id"],
    name: json["name"],
    username: json["username"],
    email: json["email"],
    status: json["status"],
    loginStatus: json["login_status"],
    lastLogin: DateTime.parse(json["last_login"]),
    verificationAt: json["verification_at"],
    verificationCode: json["verification_code"],
    langId: json["lang_id"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    logoutTime: json["logout_time"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "username": username,
    "email": email,
    "status": status,
    "login_status": loginStatus,
    "last_login": lastLogin.toIso8601String(),
    "verification_at": verificationAt,
    "verification_code": verificationCode,
    "lang_id": langId,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
    "logout_time": logoutTime,
  };
}

class Rating {
  int id;
  String logKegiatanPraktikId;
  String ratingId;
  String raterType;
  String raterId;
  String raterRoleName;

  Rating({
    required this.id,
    required this.logKegiatanPraktikId,
    required this.ratingId,
    required this.raterType,
    required this.raterId,
    required this.raterRoleName,
  });

  factory Rating.fromJson(Map<String, dynamic> json) => Rating(
    id: json["id"],
    logKegiatanPraktikId: json["log_kegiatan_praktik_id"],
    ratingId: json["rating_id"],
    raterType: json["rater_type"],
    raterId: json["rater_id"],
    raterRoleName: json["rater_role_name"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "log_kegiatan_praktik_id": logKegiatanPraktikId,
    "rating_id": ratingId,
    "rater_type": raterType,
    "rater_id": raterId,
    "rater_role_name": raterRoleName,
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

class Tindakan {
  int id;
  String nama;
  String deskripsi;
  String groupId;

  Tindakan({
    required this.id,
    required this.nama,
    required this.deskripsi,
    required this.groupId,
  });

  factory Tindakan.fromJson(Map<String, dynamic> json) => Tindakan(
    id: json["id"],
    nama: json["nama"],
    deskripsi: json["deskripsi"],
    groupId: json["group_id"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "nama": nama,
    "deskripsi": deskripsi,
    "group_id": groupId,
  };
}
