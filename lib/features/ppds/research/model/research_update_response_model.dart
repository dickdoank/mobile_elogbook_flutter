// lib/features/ppds/research/model/research_update_history_response_model.dart
// Null-safe + empty() factories, tanpa menghapus objek apa pun.

import 'dart:convert';

ResearchUpdateHistoryResponseModel researchUpdateResponseModelFromJson(
  String str,
) => ResearchUpdateHistoryResponseModel.fromJson(json.decode(str));

String researchUpdateResponseModelToJson(
  ResearchUpdateHistoryResponseModel data,
) => json.encode(data.toJson());

class ResearchUpdateHistoryResponseModel {
  final int status;
  final String statusMessage;
  final ResearchUpdateHistoryData? data;

  ResearchUpdateHistoryResponseModel({
    required this.status,
    required this.statusMessage,
    required this.data,
  });

  factory ResearchUpdateHistoryResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => ResearchUpdateHistoryResponseModel(
    status: json["status"] ?? 0,
    statusMessage: json["statusMessage"] ?? '',
    data:
        json["data"] != null
            ? ResearchUpdateHistoryData.fromJson(json["data"])
            : null,
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "statusMessage": statusMessage,
    "data": data?.toJson(),
  };

  factory ResearchUpdateHistoryResponseModel.empty() =>
      ResearchUpdateHistoryResponseModel(
        status: 0,
        statusMessage: '',
        data: ResearchUpdateHistoryData.empty(),
      );
}

class ResearchUpdateHistoryData {
  final int mahasiswaId;
  final int konsulenId;
  final String nama;
  final dynamic desc;
  final String fileLink;
  final DateTime? inisiateDate;
  final String slug;
  final int id;
  final NotificationResult? notificationResult;
  final Mahasiswa? mahasiswa;
  final Konsulen? konsulen;
  final List<History> history;

  ResearchUpdateHistoryData({
    required this.mahasiswaId,
    required this.konsulenId,
    required this.nama,
    required this.desc,
    required this.fileLink,
    required this.inisiateDate,
    required this.slug,
    required this.id,
    required this.notificationResult,
    required this.mahasiswa,
    required this.konsulen,
    required this.history,
  });

  factory ResearchUpdateHistoryData.fromJson(Map<String, dynamic> json) =>
      ResearchUpdateHistoryData(
        mahasiswaId: json["mahasiswa_id"] ?? 0,
        konsulenId: json["konsulen_id"] ?? 0,
        nama: json["nama"] ?? '',
        desc: json["desc"],
        fileLink: json["file_link"] ?? '',
        inisiateDate:
            json["inisiate_date"] != null
                ? DateTime.tryParse(json["inisiate_date"])
                : null,
        slug: json["slug"] ?? '',
        id: json["id"] ?? 0,
        notificationResult:
            json["notificationResult"] != null
                ? NotificationResult.fromJson(json["notificationResult"])
                : null,
        mahasiswa:
            json["mahasiswa"] != null
                ? Mahasiswa.fromJson(json["mahasiswa"])
                : null,
        konsulen:
            json["konsulen"] != null
                ? Konsulen.fromJson(json["konsulen"])
                : null,
        history:
            (json["history"] as List<dynamic>?)
                ?.map((x) => History.fromJson(x))
                .toList() ??
            [],
      );

  Map<String, dynamic> toJson() => {
    "mahasiswa_id": mahasiswaId,
    "konsulen_id": konsulenId,
    "nama": nama,
    "desc": desc,
    "file_link": fileLink,
    "inisiate_date": inisiateDate?.toIso8601String(),
    "slug": slug,
    "id": id,
    "notificationResult": notificationResult?.toJson(),
    "mahasiswa": mahasiswa?.toJson(),
    "konsulen": konsulen?.toJson(),
    "history": List<dynamic>.from(history.map((x) => x.toJson())),
  };

  factory ResearchUpdateHistoryData.empty() => ResearchUpdateHistoryData(
    mahasiswaId: 0,
    konsulenId: 0,
    nama: '',
    desc: null,
    fileLink: '',
    inisiateDate: null,
    slug: '',
    id: 0,
    notificationResult: null,
    mahasiswa: null,
    konsulen: null,
    history: [],
  );
}

class History {
  final int id;
  final String researchId;
  final String statusId;
  final String stateStatusId;
  final dynamic desc;
  final DateTime? tanggalWaktu;
  final Statstatus? status;
  final Statstatus? stateStatus;

  History({
    required this.id,
    required this.researchId,
    required this.statusId,
    required this.stateStatusId,
    required this.desc,
    required this.tanggalWaktu,
    required this.status,
    required this.stateStatus,
  });

  factory History.fromJson(Map<String, dynamic> json) => History(
    id: json["id"] ?? 0,
    researchId: json["research_id"]?.toString() ?? '',
    statusId: json["status_id"]?.toString() ?? '',
    stateStatusId: json["state_status_id"]?.toString() ?? '',
    desc: json["desc"],
    tanggalWaktu:
        json["tanggal_waktu"] != null
            ? DateTime.tryParse(json["tanggal_waktu"])
            : null,
    status: json["status"] != null ? Statstatus.fromJson(json["status"]) : null,
    stateStatus:
        json["state_status"] != null
            ? Statstatus.fromJson(json["state_status"])
            : null,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "research_id": researchId,
    "status_id": statusId,
    "state_status_id": stateStatusId,
    "desc": desc,
    "tanggal_waktu": tanggalWaktu?.toIso8601String(),
    "status": status?.toJson(),
    "state_status": stateStatus?.toJson(),
  };

  factory History.empty() => History(
    id: 0,
    researchId: '',
    statusId: '',
    stateStatusId: '',
    desc: null,
    tanggalWaktu: null,
    status: null,
    stateStatus: null,
  );
}

class Statstatus {
  final int id;
  final String type;
  final String category;
  final String name;
  final String desc;

  Statstatus({
    required this.id,
    required this.type,
    required this.category,
    required this.name,
    required this.desc,
  });

  factory Statstatus.fromJson(Map<String, dynamic> json) => Statstatus(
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

  factory Statstatus.empty() =>
      Statstatus(id: 0, type: '', category: '', name: '', desc: '');
}

class Konsulen {
  final int id;
  final String nama;
  final String kode;
  final String kodeBpjs;
  final String lulusan;
  final String spesialisasi;
  final String avatar;
  final dynamic nik;
  final String nip;
  final String userId;
  final String alamat;
  final dynamic postalCode;
  final dynamic villageId;
  final dynamic districtId;
  final dynamic cityId;
  final dynamic provinceId;
  final dynamic noTelp;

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
    id: json["id"] ?? 0,
    nama: json["nama"] ?? '',
    kode: json["kode"] ?? '',
    kodeBpjs: json["kode_bpjs"] ?? '',
    lulusan: json["lulusan"] ?? '',
    spesialisasi: json["spesialisasi"] ?? '',
    avatar: json["avatar"] ?? '',
    nik: json["nik"],
    nip: json["nip"] ?? '',
    userId: json["user_id"]?.toString() ?? '',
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

class Mahasiswa {
  final int id;
  final String userId;
  final String universitasId;
  final String nama;
  final String nik;
  final String nim;
  final String tempatLahir;
  final String jenisKelamin;
  final DateTime? tanggalLahir;
  final String noTelp;
  final String tahunAngkatan;
  final String avatar;
  final String jurusan;
  final dynamic provinceId;
  final dynamic cityId;
  final dynamic districtId;
  final dynamic villageId;
  final dynamic postalCode;
  final dynamic alamat;
  final dynamic statusAkademis;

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
    id: json["id"] ?? 0,
    userId: json["user_id"]?.toString() ?? '',
    universitasId: json["universitas_id"]?.toString() ?? '',
    nama: json["nama"] ?? '',
    nik: json["nik"] ?? '',
    nim: json["nim"] ?? '',
    tempatLahir: json["tempat_lahir"] ?? '',
    jenisKelamin: json["jenis_kelamin"] ?? '',
    tanggalLahir:
        json["tanggal_lahir"] != null
            ? DateTime.tryParse(json["tanggal_lahir"])
            : null,
    noTelp: json["no_telp"] ?? '',
    tahunAngkatan: json["tahun_angkatan"] ?? '',
    avatar: json["avatar"] ?? '',
    jurusan: json["jurusan"] ?? '',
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

  factory Mahasiswa.empty() => Mahasiswa(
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
    jurusan: '',
    provinceId: null,
    cityId: null,
    districtId: null,
    villageId: null,
    postalCode: null,
    alamat: null,
    statusAkademis: null,
  );
}

class NotificationResult {
  final int userId;
  final int typeId;
  final String name;
  final String message;
  final String payload;
  final String mobileTarget;
  final String webTarget;
  final int id;
  final Map<String, FcmResult> fcmResults;
  final MailResults? mailResults;
  final Sender? sender;
  final List<Sender> receivers;

  NotificationResult({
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

  factory NotificationResult.fromJson(Map<String, dynamic> json) =>
      NotificationResult(
        userId: json["user_id"] ?? 0,
        typeId: json["type_id"] ?? 0,
        name: json["name"] ?? '',
        message: json["message"] ?? '',
        payload: json["payload"] ?? '',
        mobileTarget: json["mobile_target"] ?? '',
        webTarget: json["web_target"] ?? '',
        id: json["id"] ?? 0,
        fcmResults:
            (json["fcm_results"] as Map<String, dynamic>?)?.map(
              (k, v) => MapEntry<String, FcmResult>(k, FcmResult.fromJson(v)),
            ) ??
            {},
        mailResults:
            json["mailResults"] != null
                ? MailResults.fromJson(json["mailResults"])
                : null,
        sender: json["sender"] != null ? Sender.fromJson(json["sender"]) : null,
        receivers:
            (json["receivers"] as List<dynamic>?)
                ?.map((x) => Sender.fromJson(x))
                .toList() ??
            [],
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
    "fcm_results": fcmResults.map(
      (k, v) => MapEntry<String, dynamic>(k, v.toJson()),
    ),
    "mailResults": mailResults?.toJson(),
    "sender": sender?.toJson(),
    "receivers": List<dynamic>.from(receivers.map((x) => x.toJson())),
  };

  factory NotificationResult.empty() => NotificationResult(
    userId: 0,
    typeId: 0,
    name: '',
    message: '',
    payload: '',
    mobileTarget: '',
    webTarget: '',
    id: 0,
    fcmResults: {},
    mailResults: MailResults.empty(),
    sender: Sender.empty(),
    receivers: const [],
  );
}

class FcmResult {
  final int success;
  final int failure;
  final String? message;
  final List<Result>? results;

  FcmResult({
    required this.success,
    required this.failure,
    required this.message,
    required this.results,
  });

  factory FcmResult.fromJson(Map<String, dynamic> json) => FcmResult(
    success: json["success"] ?? 0,
    failure: json["failure"] ?? 0,
    message: json["message"],
    results:
        (json["results"] as List<dynamic>?)
            ?.map((x) => Result.fromJson(x))
            .toList() ??
        [],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "failure": failure,
    "message": message,
    "results":
        results == null
            ? []
            : List<dynamic>.from(results!.map((x) => x.toJson())),
  };

  factory FcmResult.empty() =>
      FcmResult(success: 0, failure: 0, message: null, results: const []);
}

class Result {
  final String fcmToken;
  final String status;
  final ResultError? error;
  final int httpStatus;
  final Response? response;

  Result({
    required this.fcmToken,
    required this.status,
    required this.error,
    required this.httpStatus,
    required this.response,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
    fcmToken: json["fcm_token"] ?? '',
    status: json["status"] ?? '',
    error: json["error"] != null ? ResultError.fromJson(json["error"]) : null,
    httpStatus: json["http_status"] ?? 0,
    response:
        json["response"] != null ? Response.fromJson(json["response"]) : null,
  );

  Map<String, dynamic> toJson() => {
    "fcm_token": fcmToken,
    "status": status,
    "error": error?.toJson(),
    "http_status": httpStatus,
    "response": response?.toJson(),
  };

  factory Result.empty() => Result(
    fcmToken: '',
    status: '',
    error: null,
    httpStatus: 0,
    response: null,
  );
}

class ResultError {
  final ErrorError error;

  ResultError({required this.error});

  factory ResultError.fromJson(Map<String, dynamic> json) =>
      ResultError(error: ErrorError.fromJson(json["error"] ?? const {}));

  Map<String, dynamic> toJson() => {"error": error.toJson()};

  factory ResultError.empty() => ResultError(error: ErrorError.empty());
}

class ErrorError {
  final int code;
  final String message;
  final String status;
  final List<Detail> details;

  ErrorError({
    required this.code,
    required this.message,
    required this.status,
    required this.details,
  });

  factory ErrorError.fromJson(Map<String, dynamic> json) => ErrorError(
    code: json["code"] ?? 0,
    message: json["message"] ?? '',
    status: json["status"] ?? '',
    details:
        (json["details"] as List<dynamic>?)
            ?.map((x) => Detail.fromJson(x))
            .toList() ??
        [],
  );

  Map<String, dynamic> toJson() => {
    "code": code,
    "message": message,
    "status": status,
    "details": List<dynamic>.from(details.map((x) => x.toJson())),
  };

  factory ErrorError.empty() =>
      ErrorError(code: 0, message: '', status: '', details: const []);
}

class Detail {
  final String type;
  final String errorCode;

  Detail({required this.type, required this.errorCode});

  factory Detail.fromJson(Map<String, dynamic> json) =>
      Detail(type: json["@type"] ?? '', errorCode: json["errorCode"] ?? '');

  Map<String, dynamic> toJson() => {"@type": type, "errorCode": errorCode};

  factory Detail.empty() => Detail(type: '', errorCode: '');
}

class Response {
  final String name;

  Response({required this.name});

  factory Response.fromJson(Map<String, dynamic> json) =>
      Response(name: json["name"] ?? '');

  Map<String, dynamic> toJson() => {"name": name};

  factory Response.empty() => Response(name: '');
}

class MailResults {
  final String budiHartonoExampleCom;
  final String apbatech5GmailCom;

  MailResults({
    required this.budiHartonoExampleCom,
    required this.apbatech5GmailCom,
  });

  factory MailResults.fromJson(Map<String, dynamic> json) => MailResults(
    budiHartonoExampleCom: json["budi.hartono@example.com"] ?? '',
    apbatech5GmailCom: json["apbatech5@gmail.com"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "budi.hartono@example.com": budiHartonoExampleCom,
    "apbatech5@gmail.com": apbatech5GmailCom,
  };

  factory MailResults.empty() =>
      MailResults(budiHartonoExampleCom: '', apbatech5GmailCom: '');
}

class Sender {
  final int id;
  final String name;
  final String username;
  final String email;
  final String status;
  final String loginStatus;
  final DateTime? lastLogin;
  final dynamic verificationAt;
  final String? verificationCode;
  final String langId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final dynamic logoutTime;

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
    id: json["id"] ?? 0,
    name: json["name"] ?? '',
    username: json["username"] ?? '',
    email: json["email"] ?? '',
    status: json["status"] ?? '',
    loginStatus: json["login_status"] ?? '',
    lastLogin:
        json["last_login"] != null
            ? DateTime.tryParse(json["last_login"])
            : null,
    verificationAt: json["verification_at"],
    verificationCode: json["verification_code"],
    langId: json["lang_id"] ?? '',
    createdAt:
        json["created_at"] != null
            ? DateTime.tryParse(json["created_at"])
            : null,
    updatedAt:
        json["updated_at"] != null
            ? DateTime.tryParse(json["updated_at"])
            : null,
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

  factory Sender.empty() => Sender(
    id: 0,
    name: '',
    username: '',
    email: '',
    status: '',
    loginStatus: '',
    lastLogin: null,
    verificationAt: null,
    verificationCode: null,
    langId: '',
    createdAt: null,
    updatedAt: null,
    logoutTime: null,
  );
}
