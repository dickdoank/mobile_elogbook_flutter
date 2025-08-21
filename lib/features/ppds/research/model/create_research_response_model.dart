// To parse this JSON data, do
//
//   final model = CreateResearchResponseModel.fromJson(jsonMap);
//   // atau
//   final model = createResearchResponseModelFromJson(jsonString);

import 'dart:convert';

CreateResearchResponseModel createResearchResponseModelFromJson(String str) =>
    CreateResearchResponseModel.fromJson(
      json.decode(str) as Map<String, dynamic>,
    );

String createResearchResponseModelToJson(CreateResearchResponseModel data) =>
    json.encode(data.toJson());

DateTime _parseDate(dynamic v, {DateTime? fallback}) {
  if (v == null) return fallback ?? DateTime(1970, 1, 1);
  if (v is DateTime) return v;
  final parsed = DateTime.tryParse(v.toString());
  return parsed ?? (fallback ?? DateTime(1970, 1, 1));
}

/// ===================== ROOT =====================
class CreateResearchResponseModel {
  int status;
  String statusMessage;
  CreateResearchResponseData data;

  CreateResearchResponseModel({
    required this.status,
    required this.statusMessage,
    required this.data,
  });

  factory CreateResearchResponseModel.empty() => CreateResearchResponseModel(
    status: 0,
    statusMessage: '',
    data: CreateResearchResponseData.empty(),
  );

  factory CreateResearchResponseModel.fromJson(Map<String, dynamic>? json) {
    json ??= const {};
    return CreateResearchResponseModel(
      status: (json['status'] ?? 0) as int,
      statusMessage: (json['statusMessage'] ?? '') as String,
      data:
          json['data'] is Map<String, dynamic>
              ? CreateResearchResponseData.fromJson(
                json['data'] as Map<String, dynamic>,
              )
              : CreateResearchResponseData.empty(),
    );
  }

  Map<String, dynamic> toJson() => {
    'status': status,
    'statusMessage': statusMessage,
    'data': data.toJson(),
  };
}

/// ===================== DATA =====================
class CreateResearchResponseData {
  int mahasiswaId;
  int konsulenId;
  String nama;
  dynamic desc;
  String fileLink;
  DateTime inisiateDate;
  int id;
  NotificationResult notificationResult;
  Mahasiswa mahasiswa;
  Konsulen konsulen;
  List<History> history;

  CreateResearchResponseData({
    required this.mahasiswaId,
    required this.konsulenId,
    required this.nama,
    required this.desc,
    required this.fileLink,
    required this.inisiateDate,
    required this.id,
    required this.notificationResult,
    required this.mahasiswa,
    required this.konsulen,
    required this.history,
  });

  factory CreateResearchResponseData.empty() => CreateResearchResponseData(
    mahasiswaId: 0,
    konsulenId: 0,
    nama: '',
    desc: null,
    fileLink: '',
    inisiateDate: DateTime(1970, 1, 1),
    id: 0,
    notificationResult: NotificationResult.empty(),
    mahasiswa: Mahasiswa.empty(),
    konsulen: Konsulen.empty(),
    history: const [],
  );

  factory CreateResearchResponseData.fromJson(Map<String, dynamic>? json) {
    json ??= const {};
    final list = (json['history'] as List?) ?? const [];
    return CreateResearchResponseData(
      mahasiswaId: (json['mahasiswa_id'] ?? 0) as int,
      konsulenId: (json['konsulen_id'] ?? 0) as int,
      nama: (json['nama'] ?? '') as String,
      desc: json['desc'],
      fileLink: (json['file_link'] ?? '') as String,
      inisiateDate: _parseDate(json['inisiate_date']),
      id: (json['id'] ?? 0) as int,
      notificationResult:
          json['notificationResult'] is Map<String, dynamic>
              ? NotificationResult.fromJson(
                json['notificationResult'] as Map<String, dynamic>,
              )
              : NotificationResult.empty(),
      mahasiswa:
          json['mahasiswa'] is Map<String, dynamic>
              ? Mahasiswa.fromJson(json['mahasiswa'] as Map<String, dynamic>)
              : Mahasiswa.empty(),
      konsulen:
          json['konsulen'] is Map<String, dynamic>
              ? Konsulen.fromJson(json['konsulen'] as Map<String, dynamic>)
              : Konsulen.empty(),
      history:
          list
              .whereType<Map<String, dynamic>>()
              .map((e) => History.fromJson(e))
              .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'mahasiswa_id': mahasiswaId,
    'konsulen_id': konsulenId,
    'nama': nama,
    'desc': desc,
    'file_link': fileLink,
    'inisiate_date': inisiateDate.toIso8601String(),
    'id': id,
    'notificationResult': notificationResult.toJson(),
    'mahasiswa': mahasiswa.toJson(),
    'konsulen': konsulen.toJson(),
    'history': history.map((x) => x.toJson()).toList(),
  };
}

/// ===================== HISTORY =====================
class History {
  int id;
  String researchId;
  String statusId;
  String stateStatusId;
  dynamic desc;
  DateTime? tanggalWaktu;
  Statstatus status;
  Statstatus stateStatus;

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

  factory History.empty() => History(
    id: 0,
    researchId: '',
    statusId: '',
    stateStatusId: '',
    desc: null,
    tanggalWaktu: null,
    status: Statstatus.empty(),
    stateStatus: Statstatus.empty(),
  );

  factory History.fromJson(Map<String, dynamic>? json) {
    json ??= const {};
    return History(
      id: (json['id'] ?? 0) as int,
      researchId: (json['research_id'] ?? '') as String,
      statusId: (json['status_id'] ?? '') as String,
      stateStatusId: (json['state_status_id'] ?? '') as String,
      desc: json['desc'],
      tanggalWaktu:
          json['tanggal_waktu'] == null
              ? null
              : _parseDate(json['tanggal_waktu']),
      status:
          json['status'] is Map<String, dynamic>
              ? Statstatus.fromJson(json['status'] as Map<String, dynamic>)
              : Statstatus.empty(),
      stateStatus:
          json['state_status'] is Map<String, dynamic>
              ? Statstatus.fromJson(
                json['state_status'] as Map<String, dynamic>,
              )
              : Statstatus.empty(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'research_id': researchId,
    'status_id': statusId,
    'state_status_id': stateStatusId,
    'desc': desc,
    'tanggal_waktu': tanggalWaktu?.toIso8601String(),
    'status': status.toJson(),
    'state_status': stateStatus.toJson(),
  };
}

/// ===================== STATUS =====================
class Statstatus {
  int id;
  String type;
  String category;
  String name;
  String desc;

  Statstatus({
    required this.id,
    required this.type,
    required this.category,
    required this.name,
    required this.desc,
  });

  factory Statstatus.empty() =>
      Statstatus(id: 0, type: '', category: '', name: '', desc: '');

  factory Statstatus.fromJson(Map<String, dynamic>? json) {
    json ??= const {};
    return Statstatus(
      id: (json['id'] ?? 0) as int,
      type: (json['type'] ?? '') as String,
      category: (json['category'] ?? '') as String,
      name: (json['name'] ?? '') as String,
      desc: (json['desc'] ?? '') as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'type': type,
    'category': category,
    'name': name,
    'desc': desc,
  };
}

/// ===================== KONSULEN =====================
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

  factory Konsulen.empty() => Konsulen(
    id: 0,
    nama: '',
    kode: '',
    kodeBpjs: '',
    lulusan: '',
    spesialisasi: '',
    avatar: '',
    nik: '',
    nip: '',
    userId: '',
    alamat: '',
    postalCode: '',
    villageId: '',
    districtId: '',
    cityId: '',
    provinceId: '',
    noTelp: null,
  );

  factory Konsulen.fromJson(Map<String, dynamic>? json) {
    json ??= const {};
    return Konsulen(
      id: (json['id'] ?? 0) as int,
      nama: (json['nama'] ?? '') as String,
      kode: (json['kode'] ?? '') as String,
      kodeBpjs: (json['kode_bpjs'] ?? '') as String,
      lulusan: (json['lulusan'] ?? '') as String,
      spesialisasi: (json['spesialisasi'] ?? '') as String,
      avatar: (json['avatar'] ?? '') as String,
      nik: (json['nik'] ?? '') as String,
      nip: (json['nip'] ?? '') as String,
      userId: (json['user_id'] ?? '') as String,
      alamat: (json['alamat'] ?? '') as String,
      postalCode: (json['postal_code'] ?? '') as String,
      villageId: (json['village_id'] ?? '') as String,
      districtId: (json['district_id'] ?? '') as String,
      cityId: (json['city_id'] ?? '') as String,
      provinceId: (json['province_id'] ?? '') as String,
      noTelp: json['no_telp'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'nama': nama,
    'kode': kode,
    'kode_bpjs': kodeBpjs,
    'lulusan': lulusan,
    'spesialisasi': spesialisasi,
    'avatar': avatar,
    'nik': nik,
    'nip': nip,
    'user_id': userId,
    'alamat': alamat,
    'postal_code': postalCode,
    'village_id': villageId,
    'district_id': districtId,
    'city_id': cityId,
    'province_id': provinceId,
    'no_telp': noTelp,
  };
}

/// ===================== MAHASISWA =====================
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
  dynamic jurusan;
  dynamic provinceId;
  dynamic cityId;
  dynamic districtId;
  dynamic villageId;
  dynamic postalCode;
  String alamat;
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

  factory Mahasiswa.empty() => Mahasiswa(
    id: 0,
    userId: '',
    universitasId: '',
    nama: '',
    nik: '',
    nim: '',
    tempatLahir: '',
    jenisKelamin: '',
    tanggalLahir: DateTime(1970, 1, 1),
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

  factory Mahasiswa.fromJson(Map<String, dynamic>? json) {
    json ??= const {};
    return Mahasiswa(
      id: (json['id'] ?? 0) as int,
      userId: (json['user_id'] ?? '') as String,
      universitasId: (json['universitas_id'] ?? '') as String,
      nama: (json['nama'] ?? '') as String,
      nik: (json['nik'] ?? '') as String,
      nim: (json['nim'] ?? '') as String,
      tempatLahir: (json['tempat_lahir'] ?? '') as String,
      jenisKelamin: (json['jenis_kelamin'] ?? '') as String,
      tanggalLahir: _parseDate(json['tanggal_lahir']),
      noTelp: (json['no_telp'] ?? '') as String,
      tahunAngkatan: (json['tahun_angkatan'] ?? '') as String,
      avatar: (json['avatar'] ?? '') as String,
      jurusan: json['jurusan'],
      provinceId: json['province_id'],
      cityId: json['city_id'],
      districtId: json['district_id'],
      villageId: json['village_id'],
      postalCode: json['postal_code'],
      alamat: (json['alamat'] ?? '') as String,
      statusAkademis: json['status_akademis'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'user_id': userId,
    'universitas_id': universitasId,
    'nama': nama,
    'nik': nik,
    'nim': nim,
    'tempat_lahir': tempatLahir,
    'jenis_kelamin': jenisKelamin,
    'tanggal_lahir':
        '${tanggalLahir.year.toString().padLeft(4, '0')}-${tanggalLahir.month.toString().padLeft(2, '0')}-${tanggalLahir.day.toString().padLeft(2, '0')}',
    'no_telp': noTelp,
    'tahun_angkatan': tahunAngkatan,
    'avatar': avatar,
    'jurusan': jurusan,
    'province_id': provinceId,
    'city_id': cityId,
    'district_id': districtId,
    'village_id': villageId,
    'postal_code': postalCode,
    'alamat': alamat,
    'status_akademis': statusAkademis,
  };
}

/// ===================== NOTIFICATION =====================
class NotificationResult {
  int userId;
  int typeId;
  String name;
  String message;
  String payload;
  String mobileTarget;
  String webTarget;
  int id;
  Map<String, FcmResult> fcmResults;
  MailResults mailResults;
  Sender sender;
  List<Sender> receivers;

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

  factory NotificationResult.empty() => NotificationResult(
    userId: 0,
    typeId: 0,
    name: '',
    message: '',
    payload: '',
    mobileTarget: '',
    webTarget: '',
    id: 0,
    fcmResults: const {},
    mailResults: MailResults.empty(),
    sender: Sender.empty(),
    receivers: const [],
  );

  factory NotificationResult.fromJson(Map<String, dynamic>? json) {
    json ??= const {};
    final frMap = <String, FcmResult>{};
    final raw = json['fcm_results'];
    if (raw is Map) {
      raw.forEach((k, v) {
        if (k != null) {
          frMap['$k'] =
              v is Map<String, dynamic>
                  ? FcmResult.fromJson(v)
                  : FcmResult.empty();
        }
      });
    }
    final recList = (json['receivers'] as List?) ?? const [];
    return NotificationResult(
      userId: (json['user_id'] ?? 0) as int,
      typeId: (json['type_id'] ?? 0) as int,
      name: (json['name'] ?? '') as String,
      message: (json['message'] ?? '') as String,
      payload: (json['payload'] ?? '') as String,
      mobileTarget: (json['mobile_target'] ?? '') as String,
      webTarget: (json['web_target'] ?? '') as String,
      id: (json['id'] ?? 0) as int,
      fcmResults: frMap,
      mailResults:
          json['mailResults'] is Map<String, dynamic>
              ? MailResults.fromJson(
                json['mailResults'] as Map<String, dynamic>,
              )
              : MailResults.empty(),
      sender:
          json['sender'] is Map<String, dynamic>
              ? Sender.fromJson(json['sender'] as Map<String, dynamic>)
              : Sender.empty(),
      receivers:
          recList
              .whereType<Map<String, dynamic>>()
              .map((e) => Sender.fromJson(e))
              .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'user_id': userId,
    'type_id': typeId,
    'name': name,
    'message': message,
    'payload': payload,
    'mobile_target': mobileTarget,
    'web_target': webTarget,
    'id': id,
    'fcm_results': fcmResults.map((k, v) => MapEntry(k, v.toJson())),
    'mailResults': mailResults.toJson(),
    'sender': sender.toJson(),
    'receivers': receivers.map((x) => x.toJson()).toList(),
  };
}

/// ===================== FCM =====================
class FcmResult {
  int success;
  int failure;
  String? message;
  List<Result>? results;

  FcmResult({
    required this.success,
    required this.failure,
    this.message,
    this.results,
  });

  factory FcmResult.empty() =>
      FcmResult(success: 0, failure: 0, message: null, results: const []);

  factory FcmResult.fromJson(Map<String, dynamic>? json) {
    json ??= const {};
    final list = (json['results'] as List?) ?? const [];
    return FcmResult(
      success: (json['success'] ?? 0) as int,
      failure: (json['failure'] ?? 0) as int,
      message: json['message']?.toString(),
      results:
          list
              .whereType<Map<String, dynamic>>()
              .map((e) => Result.fromJson(e))
              .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'success': success,
    'failure': failure,
    'message': message,
    'results': (results ?? const []).map((x) => x.toJson()).toList(),
  };
}

class Result {
  String fcmToken;
  String status;
  ResultError error;
  int httpStatus;

  Result({
    required this.fcmToken,
    required this.status,
    required this.error,
    required this.httpStatus,
  });

  factory Result.empty() => Result(
    fcmToken: '',
    status: '',
    error: ResultError.empty(),
    httpStatus: 0,
  );

  factory Result.fromJson(Map<String, dynamic>? json) {
    json ??= const {};
    return Result(
      fcmToken: (json['fcm_token'] ?? '') as String,
      status: (json['status'] ?? '') as String,
      error:
          json['error'] is Map<String, dynamic>
              ? ResultError.fromJson(json['error'] as Map<String, dynamic>)
              : ResultError.empty(),
      httpStatus: (json['http_status'] ?? 0) as int,
    );
  }

  Map<String, dynamic> toJson() => {
    'fcm_token': fcmToken,
    'status': status,
    'error': error.toJson(),
    'http_status': httpStatus,
  };
}

class ResultError {
  ErrorError error;

  ResultError({required this.error});

  factory ResultError.empty() => ResultError(error: ErrorError.empty());

  factory ResultError.fromJson(Map<String, dynamic>? json) {
    json ??= const {};
    return ResultError(
      error:
          json['error'] is Map<String, dynamic>
              ? ErrorError.fromJson(json['error'] as Map<String, dynamic>)
              : ErrorError.empty(),
    );
  }

  Map<String, dynamic> toJson() => {'error': error.toJson()};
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

  factory ErrorError.empty() =>
      ErrorError(code: 0, message: '', status: '', details: const []);

  factory ErrorError.fromJson(Map<String, dynamic>? json) {
    json ??= const {};
    final list = (json['details'] as List?) ?? const [];
    return ErrorError(
      code: (json['code'] ?? 0) as int,
      message: (json['message'] ?? '') as String,
      status: (json['status'] ?? '') as String,
      details:
          list
              .whereType<Map<String, dynamic>>()
              .map((e) => Detail.fromJson(e))
              .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'code': code,
    'message': message,
    'status': status,
    'details': details.map((x) => x.toJson()).toList(),
  };
}

class Detail {
  String type;
  String errorCode;

  Detail({required this.type, required this.errorCode});

  factory Detail.empty() => Detail(type: '', errorCode: '');

  factory Detail.fromJson(Map<String, dynamic>? json) {
    json ??= const {};
    return Detail(
      type: (json['@type'] ?? '') as String,
      errorCode: (json['errorCode'] ?? '') as String,
    );
  }

  Map<String, dynamic> toJson() => {'@type': type, 'errorCode': errorCode};
}

/// ===================== MAIL =====================
class MailResults {
  String budiHartonoExampleCom;
  String claraSariExampleCom;

  MailResults({
    required this.budiHartonoExampleCom,
    required this.claraSariExampleCom,
  });

  factory MailResults.empty() =>
      MailResults(budiHartonoExampleCom: '', claraSariExampleCom: '');

  factory MailResults.fromJson(Map<String, dynamic>? json) {
    json ??= const {};
    return MailResults(
      budiHartonoExampleCom: (json['budi.hartono@example.com'] ?? '') as String,
      claraSariExampleCom: (json['clara.sari@example.com'] ?? '') as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'budi.hartono@example.com': budiHartonoExampleCom,
    'clara.sari@example.com': claraSariExampleCom,
  };
}

/// ===================== SENDER / USER =====================
class Sender {
  int id;
  String name;
  String username;
  String email;
  String status;
  String loginStatus;
  DateTime lastLogin;
  dynamic verificationAt;
  dynamic verificationCode;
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

  factory Sender.empty() => Sender(
    id: 0,
    name: '',
    username: '',
    email: '',
    status: '',
    loginStatus: '',
    lastLogin: DateTime(1970, 1, 1),
    verificationAt: null,
    verificationCode: null,
    langId: '',
    createdAt: DateTime(1970, 1, 1),
    updatedAt: DateTime(1970, 1, 1),
    logoutTime: null,
  );

  factory Sender.fromJson(Map<String, dynamic>? json) {
    json ??= const {};
    return Sender(
      id: (json['id'] ?? 0) as int,
      name: (json['name'] ?? '') as String,
      username: (json['username'] ?? '') as String,
      email: (json['email'] ?? '') as String,
      status: (json['status'] ?? '') as String,
      loginStatus: (json['login_status'] ?? '') as String,
      lastLogin: _parseDate(json['last_login']),
      verificationAt: json['verification_at'],
      verificationCode: json['verification_code'],
      langId: (json['lang_id'] ?? '') as String,
      createdAt: _parseDate(json['created_at']),
      updatedAt: _parseDate(json['updated_at']),
      logoutTime: json['logout_time'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'username': username,
    'email': email,
    'status': status,
    'login_status': loginStatus,
    'last_login': lastLogin.toIso8601String(),
    'verification_at': verificationAt,
    'verification_code': verificationCode,
    'lang_id': langId,
    'created_at': createdAt.toIso8601String(),
    'updated_at': updatedAt.toIso8601String(),
    'logout_time': logoutTime,
  };
}
